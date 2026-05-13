From: "FossPrime" <FossPrime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: jitsi-videobridge: Jitsi fails STUN health check on startup, remains zombie
Date: Wed, 13 May 2026 18:10:13 +0000
Message-ID: <519871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/519871
X-GitHub-Login: FossPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Describe the bug

Upon restarting the NixOS server, Jitsi-videobridge service will fail STUN health checks and remain a zombie service that is not listening to port UDP 10000 will not connect to clients when they start meetings.

Waiting a few seconds after bootup and then running `systemctl restart jitsi-videobridge` will fix the problem.

The problem perisists before and after manually setting NAT configuration. Turning the firewall on/off makes no difference.

### Steps to reproduce

Use jitsi and run `ss -ntulp`, listeners on port 10000 will be missing. Alternatively, attempt to connect with 2 clients, the session will crash as soon as the second person joins.

Making changes to the configuration, such as the resolution, will also restart the service and usually results in a zombie service. It looks like a race condition.

### Expected behaviour

A service that fails after severe errors are reported and restarts appropriately, or works the first time. 

You can mitigate the issue by diabling STUN, but that won't help when the VideoBridge crashes, which happens often. If the video bridge crashes it should restart the service, not remain a zombie with a SEVERE error at the end of it's logs.


### Screenshots

_No response_

### Relevant log output

```console
jitsi-videobridge2.service - Jitsi Videobridge
     Loaded: loaded (/etc/systemd/system/jitsi-videobridge2.service; enabled; preset: ignored)
     Active: active (running) since Wed 2026-05-13 12:53:59 CDT; 2min 27s ago
 Invocation: 500acdc745fd43e7bdc31bbb04116dd1
   Main PID: 1511 (jitsi-videobrid)
         IP: 144.1K in, 138.8K out
         IO: 46.6M read, 80K written
      Tasks: 76 (limit: 65000)
     Memory: 261.5M (peak: 264.4M)
        CPU: 4.827s
     CGroup: /system.slice/jitsi-videobridge2.service
             ├─1511 /nix/store/3hgg7pr65imdrifqqh3flg3arvkc2r22-bash-5.3p3/bin/bash /nix/store/zaqlvqarv6b49jf3hqxb7nd60fayj3qw-unit-script-jitsi-videobridge2-start/bin/jitsi-videobridge2-start
             └─1552 /nix/store/75b8mhl8vk7sclg5579ava4hqycyqfb0-openjdk-headless-21.0.10+7/bin/java -Xmx3072m -XX:+UseG1GC -XX:+HeapDumpOnOutOfMemoryError -XX:HeapDumpPath=/tmp -Djdk.tls.ephemeralDHKeySize=2048 -Dconfig.file=/nix/store/2bgzh392qk8wxcc0qq51011is7qk5w2c-jvb.conf -Djava.util.logging.config.file=/etc/jitsi/videobridge/logging.properties -Dlog4j2.formatMsgNoLookups=1 -Dnet.java.sip.communicator.SC_HOME_DIR_LOCATION=/etc/jitsi -Dnet.java.sip.communicator.SC_HOME_DIR_NAME=videobridge -Dorg.ice4j.ice.harvest.NAT_HARVESTER_LOCAL_ADDRESS=192.168.4.20 -Dorg.ice4j.ice.harvest.NAT_HARVESTER_PUBLIC_ADDRESS=139.94.158.23 -cp "/nix/store/m2j2wx01j3l66x7l2grhcl6aysja851c-jitsi-videobridge2-2.3-249-g9a2123ad4/share/jitsi-videobridge/jitsi-videobridge.jar:/nix/store/m2j2wx01j3l66x7l2grhcl6aysja851c-jitsi-videobridge2-2.3-249-g9a2123ad4/share/jitsi-videobridge/lib/*" org.jitsi.videobridge.MainKt

May 13 12:54:05 nixos jitsi-videobridge2-start[1552]:         at java.base/java.util.concurrent.ThreadPoolExecutor.runWorker(ThreadPoolExecutor.java:1144)
May 13 12:54:05 nixos jitsi-videobridge2-start[1552]:         at java.base/java.util.concurrent.ThreadPoolExecutor$Worker.run(ThreadPoolExecutor.java:642)
May 13 12:54:05 nixos jitsi-videobridge2-start[1552]:         at java.base/java.lang.Thread.run(Thread.java:1583)
May 13 12:54:09 nixos jitsi-videobridge2-start[1552]: WARNING: [65] [hostname=localhost id=localhost] MucClient.setPresenceExtensions#519: Cannot set presence extension: not connected.
May 13 12:54:10 nixos jitsi-videobridge2-start[1552]: INFO: [64] [hostname=localhost id=localhost] MucClient$2.connected#338: Connected. isSmEnabled:false isSmAvailable:false isSmResumptionPossible:false
May 13 12:54:10 nixos jitsi-videobridge2-start[1552]: INFO: [64] [hostname=localhost id=localhost] MucClient.lambda$getConnectAndLoginCallable$9#703: Logging in.
May 13 12:54:10 nixos jitsi-videobridge2-start[1552]: INFO: [64] [hostname=localhost id=localhost] MucClient$2.authenticated#351: Authenticated, resumed=false
May 13 12:54:10 nixos jitsi-videobridge2-start[1552]: INFO: [64] [hostname=localhost id=localhost] MucClient$MucWrapper.join#826: Joined MUC: jvbbrewery@internal.auth.jitsi.tdps.app
May 13 12:54:59 nixos jitsi-videobridge2-start[1552]: SEVERE: [66] HealthChecker.run#181: Health check failed in PT0.00101533S: Result(success=false, hardFailure=true, responseCode=null, sticky=false, message=Failed to bind single-port)
May 13 12:55:59 nixos jitsi-videobridge2-start[1552]: SEVERE: [66] HealthChecker.run#181: Health check failed in PT0.000095908S: Result(success=false, hardFailure=true, responseCode=null, sticky=false, message=Failed to bind single-port)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.3, NixOS, 25.11 (Xantusia), 25.11.10470.0c88e1f2bdb9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - channels(root): `"nixos-25.11, nixos-hardware"`
 - nixpkgs: `/nix/store/h8i996g5ql53vn9gimxp4gmiviiymf5p-nixos-25.11/nixos`

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/519871
