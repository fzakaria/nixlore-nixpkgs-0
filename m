From: "makefu" <github@syntax-fehler.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uhub: unstable-2019-12-13 -> 0.7.1
Date: Thu, 18 Jun 2026 10:10:15 +0000
Message-ID: <532946.patch.a6abd5a8cc12@nixpkgs.nixlore.dev>
In-Reply-To: <532946@nixpkgs.nixlore.dev>
References: <532946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532946/commits/a6abd5a8cc125d361a3726721cab144e624fdf4a
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relates to https://github.com/janvidar/uhub/issues/73
tls is no longer optional for the package, openssl dependency is always included
write example configuration into package
add versionCheckHook, project integration tests, link to changelog
modules/uhub: drop enableTLS
---
 nixos/modules/services/misc/uhub.nix | 30 ++++++++++-----------
 pkgs/by-name/uh/uhub/package.nix     | 39 ++++++++++++++++++----------
 2 files changed, 39 insertions(+), 30 deletions(-)

diff --git a/nixos/modules/services/misc/uhub.nix b/nixos/modules/services/misc/uhub.nix
index 7e9130c8ff4d..62037846fef5 100644
--- a/nixos/modules/services/misc/uhub.nix
+++ b/nixos/modules/services/misc/uhub.nix
@@ -119,25 +119,21 @@ in
 
       systemd.services = lib.attrsets.mapAttrs' (name: cfg: {
         name = "uhub-${name}";
-        value =
-          let
-            pkg = pkgs.uhub.override { tlsSupport = cfg.enableTLS; };
-          in
-          {
-            description = "high performance peer-to-peer hub for the ADC network";
-            after = [ "network.target" ];
-            wantedBy = [ "multi-user.target" ];
-            reloadIfChanged = true;
-            serviceConfig = {
-              Type = "notify";
-              ExecStart = "${pkg}/bin/uhub -c /etc/uhub/${name}.conf -L";
-              ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
-              DynamicUser = true;
+        value = {
+          description = "high performance peer-to-peer hub for the ADC network";
+          after = [ "network.target" ];
+          wantedBy = [ "multi-user.target" ];
+          reloadIfChanged = true;
+          serviceConfig = {
+            Type = "notify";
+            ExecStart = "${lib.getExe pkgs.uhub} -c /etc/uhub/${name}.conf -L";
+            ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
+            DynamicUser = true;
 
-              AmbientCapabilities = "CAP_NET_BIND_SERVICE";
-              CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
-            };
+            AmbientCapabilities = "CAP_NET_BIND_SERVICE";
+            CapabilityBoundingSet = "CAP_NET_BIND_SERVICE";
           };
+        };
       }) hubs;
     };
 
diff --git a/pkgs/by-name/uh/uhub/package.nix b/pkgs/by-name/uh/uhub/package.nix
index 35669fcfc11d..8f1eca5e2766 100644
--- a/pkgs/by-name/uh/uhub/package.nix
+++ b/pkgs/by-name/uh/uhub/package.nix
@@ -7,48 +7,61 @@
   sqlite,
   pkg-config,
   systemd,
-  tlsSupport ? false,
+  versionCheckHook,
+  perl,
 }:
 
-assert tlsSupport -> openssl != null;
-
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "uhub";
-  version = "unstable-2019-12-13";
+  version = "0.7.1";
 
   src = fetchFromGitHub {
     owner = "janvidar";
     repo = "uhub";
-    rev = "35d8088b447527f56609b85b444bd0b10cd67b5c";
-    hash = "sha256-CdTTf82opnpjd7I9TTY+JDEZSfdGFPE0bq/xsafwm/w=";
+    rev = finalAttrs.version;
+    hash = "sha256-TXE8/qBKeG/mQVydzus5ok8WnAOP+GoNavjgMslvYrI=";
   };
 
   nativeBuildInputs = [
     cmake
     pkg-config
+    perl
   ];
   buildInputs = [
+    openssl
     sqlite
     systemd
-  ]
-  ++ lib.optional tlsSupport openssl;
+  ];
 
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail "/usr/lib/uhub/" "$out/plugins" \
-      --replace-fail "/etc/uhub" "$TMPDIR" \
-      --replace-fail "cmake_minimum_required (VERSION 2.8.2)" "cmake_minimum_required(VERSION 3.10)"
+      --replace-fail "/etc/uhub" "$out/share/doc/uhub"
   '';
 
   cmakeFlags = [
     "-DSYSTEMD_SUPPORT=ON"
-    "-DSSL_SUPPORT=${if tlsSupport then "ON" else "OFF"}"
   ];
 
+  # run generated autotest-bin for integration-testing
+  # skipped tests: fuzzing + stress tests
+  doCheck = true;
+  checkPhase = ''
+    runHook preCheck
+    ./autotest-bin
+    runHook postCheck
+  '';
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "-V";
+  doInstallCheck = true;
+
   meta = {
     description = "High performance peer-to-peer hub for the ADC network";
     homepage = "https://www.uhub.org/";
+    changelog = "https://github.com/janvidar/uhub/blob/${finalAttrs.src.rev}/ChangeLog";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.unix;
+    mainProgram = "uhub";
   };
-}
+})
