From: "B4dM4n" <B4dM4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/unifi: shutdown very slow due to mongodb
Date: Wed, 01 Apr 2026 11:06:36 +0000
Message-ID: <502333.c4169284955@nixpkgs.nixlore.dev>
In-Reply-To: <502333@nixpkgs.nixlore.dev>
References: <502333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/502333#issuecomment-4169284955
X-GitHub-Login: B4dM4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I experimented with the systemd kill options a bit and could not get the unifi java process to kill the self managed mongod process. There are many ways to [stop a mongod process](https://www.mongodb.com/docs/manual/tutorial/manage-mongodb-processes/#stop-mongod-processes) and I'm not sure which one unifi uses, but I would hope/guess they use signals.

Unfortunately, looking with strace at the mongod process did only reveal the signals sent by systemd.

Without signals from the unifi process, we need to rely on systemd signals to stop mongod.

Setting `KillMode = "control-group"` is basically a noop, as it's the [default value](https://www.freedesktop.org/software/systemd/man/latest/systemd.kill.html#KillMode=).
Especially in the presence of `KillSignal = "SIGCONT"`, which is currently [set](https://github.com/NixOS/nixpkgs/blob/2f4fd5e1abf9bac8c1d22750c701a7a5e6b524c6/nixos/modules/services/networking/unifi.nix#L173).

What worked was setting `KillSignal = lib.mkForce "SIGTERM"` and `SuccessExitStatus = 143`. This results in a clean shutdown of the unifi and mongod processes, but might introduce failures in the unifi process, if mongod exits before the unifi shutdown is complete.

A safer option would probably be to delay the `SIGTERM` to mongod, until the unifi process has exited:
```
ExecStop = lib.mkAfter [ "${lib.getExe' pkgs.util-linux "waitpid"} -t 30 -e $MAINPID" ];
```
This way, the unifi process gets 30s to respond to the `stop` request from the current `ExecStop` and afterwards systemd sends `SIGTERM` to the remaining processes, which instructs mongod to cleanly shutdown.

I also looked at the upstream systemd service file to see what they do to manage the mongod process and suspect, it has changed a bit since the creation of the unifi module.
There seems to be an option to use a systemd managed mongod process, which would be nice and solve the shutdown problems. But integrating this is probably a bigger task.

Otherwise they seem to rely on unifi killing mongod, because `KillMode=process` does not send signals to child processes. They also use `SuccessExitStatus=143` and removed the `ExecStop=... ace.jar stop` usage.

Based on our current issue with stopping mongod, this combination sounds like the upstream service file does not stop the mongod process and is leaving behind a dangling process.

  Upstream unifi.service```
  [Unit]
  Description=unifi
  Requires=network.target
  After=network.target

  [Service]
  User=unifi
  Restart=always
  TimeoutSec=15min
  KillMode=process
  NotifyAccess=main
  WorkingDirectory=/usr/lib/unifi/
  RuntimeDirectory=unifi
  SuccessExitStatus=143
  RestartPreventExitStatus=2
  Type=notify
  Environment="UNIFI_CORE_ENABLED=false" "UNIFI_MONGODB_SERVICE_ENABLED=false" "UNIFI_JVM_OPTS=-Xmx1024M -XX:+UseParallelGC"
  EnvironmentFile=-/usr/lib/unifi/data/system_env
  EnvironmentFile=-/etc/default/unifi
  ExecStartPre=/usr/sbin/unifi-network-service-helper init
  ExecStartPre=+/usr/sbin/unifi-network-service-helper init-uos
  ExecStart=/usr/bin/java \
      -Dfile.encoding=UTF-8 \
      -Djava.awt.headless=true \
      -Dapple.awt.UIElement=true \
      -Dunifi.core.enabled=${UNIFI_CORE_ENABLED} \
      -Dunifi.mongodb.service.enabled=${UNIFI_MONGODB_SERVICE_ENABLED} \
      $UNIFI_JVM_OPTS \
      -XX:+ExitOnOutOfMemoryError \
      -XX:+CrashOnOutOfMemoryError \
      -XX:ErrorFile=/usr/lib/unifi/logs/unifi_crash.log \
      -Xlog:gc:logs/gc.log:time:filecount=2,filesize=5M \
      --add-opens java.base/java.lang=ALL-UNNAMED \
      --add-opens java.base/java.time=ALL-UNNAMED \
      --add-opens java.base/sun.security.util=ALL-UNNAMED \
      --add-opens java.base/java.io=ALL-UNNAMED \
      --add-opens java.rmi/sun.rmi.transport=ALL-UNNAMED \
      -jar /usr/lib/unifi/lib/ace.jar start
  ExecStopPost=+/usr/sbin/unifi-network-service-helper cleanup

  [Install]
  WantedBy=multi-user.target
  ```
So my proposed fix would look like this:
```diff
diff --git a/nixos/modules/services/networking/unifi.nix b/nixos/modules/services/networking/unifi.nix
index 50f8f844188a..f4e129adbc5e 100644
--- a/nixos/modules/services/networking/unifi.nix
+++ b/nixos/modules/services/networking/unifi.nix
@@ -160,17 +160,15 @@ in
       serviceConfig = {
         Type = "notify";
         ExecStart = "${cmd} start";
-        ExecStop = "${cmd} stop";
+        ExecStop = [
+          "${cmd} stop"
+          # wait for unifi to exit before stopping (sending SIGTERM) mongod
+          "${lib.getExe' pkgs.util-linux "waitpid"} -t 30 -e $MAINPID"
+        ];
         Restart = "always";
-        TimeoutSec = "5min";
         User = "unifi";
         UMask = "0077";
         WorkingDirectory = "${stateDir}";
-        # the stop command exits while the main process is still running, and unifi
-        # wants to manage its own child processes. this means we have to set KillSignal
-        # to something the main process ignores, otherwise every stop will have unifi.service
-        # fail with SIGTERM status.
-        KillSignal = "SIGCONT";

         # Hardening
         AmbientCapabilities = "";
```
With a temporary solution being:
```nix
systemd.services.unifi.serviceConfig.ExecStop = lib.mkAfter [
  "${lib.getExe' pkgs.util-linux "waitpid"} -t 30 -e $MAINPID"
];
systemd.services.unifi.serviceConfig.KillSignal = lib.mkForce "SIGTERM";
```
