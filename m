From: "Parrot7483" <parrot7483@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/pcscd: etc
Date: Thu, 16 Oct 2025 17:59:00 +0000
Message-ID: <452666.patch.af05995b4d79@nixpkgs.nixlore.dev>
In-Reply-To: <452666@nixpkgs.nixlore.dev>
References: <452666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452666/commits/af05995b4d79beeb2c07db34bfa5a8e4968d4815
X-GitHub-Login: parrot7483
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Harden the systemd pcscd service. Use the same settings as the upstream
definition.

https://salsa.debian.org/rousseau/PCSC/-/blob/master/etc/pcscd.service.in
---
 nixos/modules/services/hardware/pcscd.nix | 46 +++++++++++++++++------
 pkgs/by-name/pc/pcsclite/package.nix      |  5 ++-
 2 files changed, 38 insertions(+), 13 deletions(-)

diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
index 10229c468740..76b3fbe5e509 100644
--- a/nixos/modules/services/hardware/pcscd.nix
+++ b/nixos/modules/services/hardware/pcscd.nix
@@ -121,18 +121,40 @@ in
         ) cfg.extendReaderNames;
       };
 
-      # If the cfgFile is empty and not specified (in which case the default
-      # /etc/reader.conf is assumed), pcscd will happily start going through the
-      # entire confdir (/etc in our case) looking for a config file and try to
-      # parse everything it finds. Doesn't take a lot of imagination to see how
-      # well that works. It really shouldn't do that to begin with, but to work
-      # around it, we force the path to the cfgFile.
-      #
-      # https://github.com/NixOS/nixpkgs/issues/121088
-      serviceConfig.ExecStart = [
-        ""
-        "${lib.getExe package} -f -x -c ${cfgFile} ${lib.escapeShellArgs cfg.extraArgs}"
-      ];
+      serviceConfig = {
+        # If the cfgFile is empty and not specified (in which case the default
+        # /etc/reader.conf is assumed), pcscd will happily start going through the
+        # entire confdir (/etc in our case) looking for a config file and try to
+        # parse everything it finds. Doesn't take a lot of imagination to see how
+        # well that works. It really shouldn't do that to begin with, but to work
+        # around it, we force the path to the cfgFile.
+        #
+        # https://github.com/NixOS/nixpkgs/issues/121088
+        ExecStart = [
+          ""
+          "${lib.getExe package} -f -x -c ${cfgFile} ${lib.escapeShellArgs cfg.extraArgs}"
+        ];
+
+        CapabilityBoundingSet = "";
+        LockPersonality = true;
+        MemoryDenyWriteExecute = true;
+        NoNewPrivileges = true;
+        PrivateTmp = true;
+        PrivateUsers = "identity";
+        ProtectClock = true;
+        ProtectControlGroups = true;
+        ProtectHome = true;
+        ProtectHostname = true;
+        ProtectKernelLogs = true;
+        ProtectKernelModules = true;
+        ProtectKernelTunables = true;
+        ProtectProc = "invisible";
+        ProtectSystem = "strict";
+        RestrictNamespaces = true;
+        RestrictRealtime = true;
+        RestrictSUIDSGID = true;
+        UMask = "0077";
+      };
     };
   };
 }
diff --git a/pkgs/by-name/pc/pcsclite/package.nix b/pkgs/by-name/pc/pcsclite/package.nix
index 552df8b13486..51024fdb2ffe 100644
--- a/pkgs/by-name/pc/pcsclite/package.nix
+++ b/pkgs/by-name/pc/pcsclite/package.nix
@@ -125,7 +125,10 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://salsa.debian.org/rousseau/PCSC/-/blob/${finalAttrs.version}/ChangeLog";
     license = lib.licenses.bsd3;
     mainProgram = "pcscd";
-    maintainers = [ lib.maintainers.anthonyroussel ];
+    maintainers = [
+      lib.maintainers.anthonyroussel
+      lib.maintainers.parrot7483
+    ];
     pkgConfigModules = [ "libpcsclite" ];
     platforms = lib.platforms.unix;
     broken = !(polkitSupport -> dbusSupport) || !(systemdSupport -> dbusSupport);
