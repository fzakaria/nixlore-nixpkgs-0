From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: remove optional builtins prefixes from prelude functions
Date: Sun, 16 Nov 2025 18:39:58 +0000
Message-ID: <447403.c3539118769@nixpkgs.nixlore.dev>
In-Reply-To: <447403@nixpkgs.nixlore.dev>
References: <447403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447403#issuecomment-3539118769
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I skimmed through the diff and couldn't see any issues. I've **not** attempted to reproduce via the script.

I resolved merge conflicts by running the script on a fresh `git reset --hard master` branch, resulting in the following relevant (I removed totally irrelevant parts) diff against the previous diff:

`git diff` against the previous `git diff`
```diff
--- 2025-10-07 (035a24e7ed33009b8a503ad0b76679665b8977a8)
+++ 2025-11-16 (dc9c0ac7b54813a95edf964b742d6cfe3fc29bcb)
@@ -781,6 +781,19 @@
                else
                  "${name}=${value}";
              tagsStr = lib.concatStringsSep "," (lib.mapAttrsToList tagStr cfg.tags);
+diff --git a/nixos/modules/services/continuous-integration/radicle/adapters/native.nix b/nixos/modules/services/continuous-integration/radicle/adapters/native.nix
+index 5ac5d02fbbe6..8e2a19f447d6 100644
+--- a/nixos/modules/services/continuous-integration/radicle/adapters/native.nix
++++ b/nixos/modules/services/continuous-integration/radicle/adapters/native.nix
+@@ -129,7 +129,7 @@ in
+     systemd.tmpfiles.settings.radicle-native-ci = lib.listToAttrs (
+       map (
+         instance:
+-        lib.nameValuePair (builtins.dirOf instance.settings.log) {
++        lib.nameValuePair (dirOf instance.settings.log) {
+           d = {
+             user = config.users.users.radicle.name;
+             group = config.users.groups.radicle.name;
 diff --git a/nixos/modules/services/databases/foundationdb.nix b/nixos/modules/services/databases/foundationdb.nix
 index dd55e0e0dd2b..f7beb7289a52 100644
 --- a/nixos/modules/services/databases/foundationdb.nix
@@ -1214,13 +1227,13 @@
          Environment = [
 -          "PORT=${builtins.toString cfg.port}"
 +          "PORT=${toString cfg.port}"
-           "TZ=${config.time.timeZone}"
            "MEDIA_PATH=${cfg.mediaDir}"
            "CONFIG_PATH=${stateDir}"
+           "DATABASE_PATH=${stateDir}/db/pinchflat.db"
 @@ -160,7 +160,7 @@ in
-           "PHX_SERVER=true"
          ]
          ++ optional cfg.selfhosted [ "RUN_CONTEXT=selfhosted" ]
+         ++ optional (!isNull config.time.timeZone) "TZ=${config.time.timeZone}"
 -        ++ attrValues (mapAttrs (name: value: name + "=" + builtins.toString value) cfg.extraConfig);
 +        ++ attrValues (mapAttrs (name: value: name + "=" + toString value) cfg.extraConfig);
          EnvironmentFile = optional (cfg.secretsFile != null) cfg.secretsFile;
@@ -1433,12 +1446,12 @@
              ++ lib.optional (cfg.keepalive != null) "--keepalive ${cfg.keepalive}"
              ++ lib.optional (cfg.backend != null) "--backend ${cfg.backend}"
 diff --git a/nixos/modules/services/networking/ddclient.nix b/nixos/modules/services/networking/ddclient.nix
-index 54e488db9856..26107448a880 100644
+index 773387939a7c..56f7fc0eb5e2 100644
 --- a/nixos/modules/services/networking/ddclient.nix
 +++ b/nixos/modules/services/networking/ddclient.nix
-@@ -8,7 +8,7 @@ let
+@@ -7,7 +7,7 @@
+ let
    cfg = config.services.ddclient;
-   boolToStr = bool: if bool then "yes" else "no";
    dataDir = "/var/lib/ddclient";
 -  StateDirectory = builtins.baseNameOf dataDir;
 +  StateDirectory = baseNameOf dataDir;
@@ -1590,23 +1603,23 @@
                ${iptables} -w -t nat -A nixos-nat-post \
                  -d ${destinationIP} -p ${fwd.proto} \
 diff --git a/nixos/modules/services/networking/nebula.nix b/nixos/modules/services/networking/nebula.nix
-index 81a50f60bd44..1f24c5fb02e4 100644
+index d309054f50b0..12743329ff59 100644
 --- a/nixos/modules/services/networking/nebula.nix
 +++ b/nixos/modules/services/networking/nebula.nix
-@@ -248,7 +248,7 @@ in
-             lib.warnIf
-               ((settings.lighthouse.am_lighthouse || settings.relay.am_relay) && settings.listen.port == 0)
-               ''
--                Nebula network '${netName}' is configured as a lighthouse or relay, and its port is ${builtins.toString settings.listen.port}.
-+                Nebula network '${netName}' is configured as a lighthouse or relay, and its port is ${toString settings.listen.port}.
-                 You will likely experience connectivity issues: https://nebula.defined.net/docs/config/listen/#listenport
-               ''
-               settings
+@@ -51,7 +51,7 @@ let
+       lib.warnIf
+         ((settings.lighthouse.am_lighthouse || settings.relay.am_relay) && settings.listen.port == 0)
+         ''
+-          Nebula network '${netName}' is configured as a lighthouse or relay, and its port is ${builtins.toString settings.listen.port}.
++          Nebula network '${netName}' is configured as a lighthouse or relay, and its port is ${toString settings.listen.port}.
+           You will likely experience connectivity issues: https://nebula.defined.net/docs/config/listen/#listenport
+         ''
+         settings
 diff --git a/nixos/modules/services/networking/netbird.nix b/nixos/modules/services/networking/netbird.nix
-index 7b9b7183394c..4fcd3ba8cc96 100644
+index ba2c1be37c52..eaf569d783b3 100644
 --- a/nixos/modules/services/networking/netbird.nix
 +++ b/nixos/modules/services/networking/netbird.nix
-@@ -204,7 +204,7 @@ in
+@@ -203,7 +203,7 @@ in
                      NB_SERVICE = client.service.name;
                      NB_WIREGUARD_PORT = toString client.port;
                    } // optionalAttrs (client.dns-resolver.address != null) {
@@ -1831,11 +1844,24 @@
        };

        serviceConfig = {
+diff --git a/nixos/modules/services/networking/searx.nix b/nixos/modules/services/networking/searx.nix
+index 8603084f0658..8f09ad170ac7 100644
+--- a/nixos/modules/services/networking/searx.nix
++++ b/nixos/modules/services/networking/searx.nix
+@@ -14,7 +14,7 @@ let
+   cfg = config.services.searx;
+
+   settingsFile = pkgs.writeText "settings.yml" (
+-    builtins.toJSON (builtins.removeAttrs cfg.settings [ "redis" ])
++    builtins.toJSON (removeAttrs cfg.settings [ "redis" ])
+   );
+
+   faviconsSettingsFile = (pkgs.formats.toml { }).generate "favicons.toml" cfg.faviconsSettings;
 diff --git a/nixos/modules/services/networking/snowflake-proxy.nix b/nixos/modules/services/networking/snowflake-proxy.nix
-index 046ca5c7b5fc..d01e52cb79c3 100644
+index a8e86bcde0d4..48ea5d961c7c 100644
 --- a/nixos/modules/services/networking/snowflake-proxy.nix
 +++ b/nixos/modules/services/networking/snowflake-proxy.nix
-@@ -49,7 +49,7 @@ in
+@@ -56,7 +56,7 @@ in
            "${pkgs.snowflake}/bin/proxy "
            + concatStringsSep " " (
              optional (cfg.broker != null) "-broker ${cfg.broker}"
@@ -1843,9 +1869,22 @@
 +            ++ optional (cfg.capacity != null) "-capacity ${toString cfg.capacity}"
              ++ optional (cfg.relay != null) "-relay ${cfg.relay}"
              ++ optional (cfg.stun != null) "-stun ${cfg.stun}"
-           );
+             ++ cfg.extraFlags
+diff --git a/nixos/modules/services/networking/syncthing.nix b/nixos/modules/services/networking/syncthing.nix
+index 9bc65451a1e0..98b9aab26cf5 100644
+--- a/nixos/modules/services/networking/syncthing.nix
++++ b/nixos/modules/services/networking/syncthing.nix
+@@ -144,7 +144,7 @@ let
+                   jsonPreSecretsFile = pkgs.writeTextFile {
+                     name = "${conf_type}-${new_cfg.id}-conf-pre-secrets.json";
+                     # Remove the ignorePatterns attribute, it is handled separately
+-                    text = builtins.toJSON (builtins.removeAttrs new_cfg [ "ignorePatterns" ]);
++                    text = builtins.toJSON (removeAttrs new_cfg [ "ignorePatterns" ]);
+                   };
+                   injectSecretsJqCmd =
+                     {
 diff --git a/nixos/modules/services/networking/tailscale.nix b/nixos/modules/services/networking/tailscale.nix
-index 0b6e110d2caa..7495dec5d6b9 100644
+index a4c13522ca04..0d3e5ae78429 100644
 --- a/nixos/modules/services/networking/tailscale.nix
 +++ b/nixos/modules/services/networking/tailscale.nix
 @@ -147,7 +147,7 @@ in
@@ -1913,6 +1952,22 @@
          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
          StateDirectory = "whoogle-search";
          StateDirectoryMode = "0750";
+diff --git a/nixos/modules/services/networking/wireguard-networkd.nix b/nixos/modules/services/networking/wireguard-networkd.nix
+index a33361c88f3e..f11ae2ee618e 100644
+--- a/nixos/modules/services/networking/wireguard-networkd.nix
++++ b/nixos/modules/services/networking/wireguard-networkd.nix
+@@ -31,10 +31,7 @@ let
+
+   fwMarkFromHexOrNum =
+     fwMark:
+-    if (lib.hasPrefix "0x" fwMark) then
+-      lib.fromHexString fwMark
+-    else
+-      (builtins.fromTOML "v=${fwMark}").v;
++    if (lib.hasPrefix "0x" fwMark) then lib.fromHexString fwMark else (fromTOML "v=${fwMark}").v;
+
+   privateKeyCredential = interfaceName: escapeCredentialName "wireguard-${interfaceName}-private-key";
+   presharedKeyCredential =
 diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
 index 5d1ecd7f4797..c773ff3799ef 100644
 --- a/nixos/modules/services/networking/yggdrasil.nix
@@ -2874,25 +2929,25 @@
          in
          "${n} ${v.device} ${if v.keyFile == null then "-" else v.keyFile} ${lib.concatStringsSep "," opts}"
 diff --git a/nixos/modules/system/boot/systemd/initrd.nix b/nixos/modules/system/boot/systemd/initrd.nix
-index 761d05fc873e..9ea683d3d885 100644
+index 04c814b7ec6e..53a73641f245 100644
 --- a/nixos/modules/system/boot/systemd/initrd.nix
 +++ b/nixos/modules/system/boot/systemd/initrd.nix
-@@ -567,7 +567,7 @@ in
-         "${config.system.nixos-init.package}/bin/initrd-init"
+@@ -583,7 +583,7 @@ in
+         "${pkgs.bashNonInteractive}/bin"
        ]
        ++ jobScripts
--      ++ map (c: builtins.removeAttrs c [ "text" ]) (builtins.attrValues cfg.contents);
-+      ++ map (c: removeAttrs c [ "text" ]) (builtins.attrValues cfg.contents);
+-      ++ map (c: builtins.removeAttrs c [ "text" ]) (builtins.attrValues cfg.contents)
++      ++ map (c: removeAttrs c [ "text" ]) (builtins.attrValues cfg.contents)
+       ++ lib.optional (pkgs.stdenv.hostPlatform.libc == "glibc") "${pkgs.glibc}/lib/libnss_files.so.2";

        targets.initrd.aliases = [ "default.target" ];
-       units =
 diff --git a/nixos/modules/system/boot/systemd/shutdown.nix b/nixos/modules/system/boot/systemd/shutdown.nix
-index b42aaf5a0d32..279fbcce179d 100644
+index 754e38b9714d..def2057c865e 100644
 --- a/nixos/modules/system/boot/systemd/shutdown.nix
 +++ b/nixos/modules/system/boot/systemd/shutdown.nix
-@@ -46,7 +46,7 @@ in
+@@ -65,7 +65,7 @@ in
+     ++ lib.optionals cfg.shell.enable [
        pkgs.runtimeShell
-       "${pkgs.coreutils}/bin"
      ]
 -    ++ map (c: builtins.removeAttrs c [ "text" ]) (builtins.attrValues cfg.contents);
 +    ++ map (c: removeAttrs c [ "text" ]) (builtins.attrValues cfg.contents);
@@ -3664,6 +3719,32 @@
        }
      ))
      # Get all the values we applied the above function upon
+diff --git a/nixos/tests/systemd-user-linger-purge.nix b/nixos/tests/systemd-user-linger-purge.nix
+index 90cdda3d87e7..4c90b4f8786c 100644
+--- a/nixos/tests/systemd-user-linger-purge.nix
++++ b/nixos/tests/systemd-user-linger-purge.nix
+@@ -15,7 +15,7 @@ rec {
+
+   testScript =
+     let
+-      uidStrings = builtins.mapAttrs (k: v: builtins.toString v.uid) nodes.machine.users.users;
++      uidStrings = builtins.mapAttrs (k: v: toString v.uid) nodes.machine.users.users;
+     in
+     ''
+       machine.fail("test -e /var/lib/systemd/linger/bob")
+diff --git a/nixos/tests/systemd-user-linger.nix b/nixos/tests/systemd-user-linger.nix
+index 357bf632e50f..b176a6d57f7a 100644
+--- a/nixos/tests/systemd-user-linger.nix
++++ b/nixos/tests/systemd-user-linger.nix
+@@ -19,7 +19,7 @@ rec {
+
+   testScript =
+     let
+-      uidStrings = builtins.mapAttrs (k: v: builtins.toString v.uid) nodes.machine.users.users;
++      uidStrings = builtins.mapAttrs (k: v: toString v.uid) nodes.machine.users.users;
+     in
+     ''
+       machine.wait_for_file("/var/lib/systemd/linger/alice")
 diff --git a/nixos/tests/taskchampion-sync-server.nix b/nixos/tests/taskchampion-sync-server.nix
 index 474c0bd8834e..cec79c09975d 100644
 --- a/nixos/tests/taskchampion-sync-server.nix
@@ -3704,43 +3785,47 @@

        server.wait_for_unit("prosody.service")
 diff --git a/nixos/tests/web-servers/h2o/basic.nix b/nixos/tests/web-servers/h2o/basic.nix
-index 622bb96929bf..5fb287922281 100644
+index 6c8c863475c0..7e1fa669e372 100644
 --- a/nixos/tests/web-servers/h2o/basic.nix
 +++ b/nixos/tests/web-servers/h2o/basic.nix
-@@ -124,8 +124,8 @@ in
-   };
-   testScript =
+@@ -135,8 +135,8 @@ in
+     { nodes, ... }:
      let
--      portStrHTTP = builtins.toString port.HTTP;
--      portStrTLS = builtins.toString port.TLS;
-+      portStrHTTP = toString port.HTTP;
-+      portStrTLS = toString port.TLS;
+       inherit (nodes) server;
+-      portStrHTTP = builtins.toString server.services.h2o.defaultHTTPListenPort;
+-      portStrTLS = builtins.toString server.services.h2o.defaultTLSListenPort;
++      portStrHTTP = toString server.services.h2o.defaultHTTPListenPort;
++      portStrTLS = toString server.services.h2o.defaultTLSListenPort;
      in
      # python
      ''
 diff --git a/nixos/tests/web-servers/h2o/mruby.nix b/nixos/tests/web-servers/h2o/mruby.nix
-index b99a4c840b15..ad9437308703 100644
+index c9a4d95c056b..b0c60e26c0d9 100644
 --- a/nixos/tests/web-servers/h2o/mruby.nix
 +++ b/nixos/tests/web-servers/h2o/mruby.nix
-@@ -51,7 +51,7 @@ in
-
-   testScript =
+@@ -59,7 +59,7 @@ in
+     { nodes, ... }:
      let
--      portStr = builtins.toString port;
-+      portStr = toString port;
+       inherit (nodes) server;
+-      portStr = builtins.toString server.services.h2o.settings.listen;
++      portStr = toString server.services.h2o.settings.listen;
+       origin = "http://server:${portStr}";
      in
      # python
-     ''
 diff --git a/nixos/tests/web-servers/h2o/tls-recommendations.nix b/nixos/tests/web-servers/h2o/tls-recommendations.nix
-index a99725f19b10..d361eeb909c5 100644
+index 0fca6dbbb1b9..ca5116494fab 100644
 --- a/nixos/tests/web-servers/h2o/tls-recommendations.nix
 +++ b/nixos/tests/web-servers/h2o/tls-recommendations.nix
-@@ -79,7 +79,7 @@ in
-
-   testScript =
+@@ -90,9 +90,9 @@ in
+     { nodes, ... }:
      let
--      portStr = builtins.toString port;
-+      portStr = toString port;
+       inherit (nodes) server_modern server_intermediate server_old;
+-      modernPortStr = builtins.toString server_modern.services.h2o.hosts.${domain}.tls.port;
+-      intermediatePortStr = builtins.toString server_intermediate.services.h2o.hosts.${domain}.tls.port;
+-      oldPortStr = builtins.toString server_old.services.h2o.hosts.${domain}.tls.port;
++      modernPortStr = toString server_modern.services.h2o.hosts.${domain}.tls.port;
++      intermediatePortStr = toString server_intermediate.services.h2o.hosts.${domain}.tls.port;
++      oldPortStr = toString server_old.services.h2o.hosts.${domain}.tls.port;
      in
      # python
      ''
```
> Other than merge conflicts and waiting a little for anyone who wants to review more thoroughly, this LGTM.

Should we merge this PR this time after sufficient approval, since there has not really been any activity here?
