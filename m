From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] lk-jwt-service: 0.4.4 -> 0.8.0
Date: Fri, 02 Oct 2026 16:20:28 +0000
Message-ID: <569498.patch.d84734782128@nixpkgs.nixlore.dev>
In-Reply-To: <569498@nixpkgs.nixlore.dev>
References: <569498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569498/commits/d847347821284f99fffcedeb624c5631801326ab
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md       |  2 ++
 nixos/tests/matrix/lk-jwt-service.nix      |  3 ++-
 pkgs/by-name/lk/lk-jwt-service/package.nix | 20 +++++++++++++++-----
 3 files changed, 19 insertions(+), 6 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index 36f2eda94a47..d7bbc295cb76 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -202,6 +202,8 @@
 
 - `iocaine` has been updated to `3.5.1`.
 
+- `lk-jwt-service` has been updated past `0.5.0`, the `LIVEKIT_FULL_ACCESS_HOMESERVERS` config option is no longer optional.
+
 - `librest` providing 0.7 ABI was removed. `librest_1_0` providing 1.0 ABI was renamed to `librest` and `librest_1_0` was kept as an alias.
 
 - `secretspec-ffi` has been renamed to `libsecretspec` and updated to 0.21.0.
diff --git a/nixos/tests/matrix/lk-jwt-service.nix b/nixos/tests/matrix/lk-jwt-service.nix
index 3914200babd6..e346b01474eb 100644
--- a/nixos/tests/matrix/lk-jwt-service.nix
+++ b/nixos/tests/matrix/lk-jwt-service.nix
@@ -16,11 +16,12 @@
       livekitUrl = "wss://127.0.0.1:8100";
       port = 8000;
     };
+    systemd.services.lk-jwt-service.environment.LIVEKIT_FULL_ACCESS_HOMESERVERS = "*";
   };
 
   testScript = ''
     machine.wait_for_unit("lk-jwt-service.service")
     machine.wait_for_open_port(8000)
-    machine.succeed('curl 127.0.0.1:8000/sfu/get -sLX POST -w "%{http_code}" | grep -q "^400"')
+    machine.succeed('curl 127.0.0.1:8000/sfu/get -sLX POST -o /dev/null -w "%{http_code}" | grep -q "^400"')
   '';
 }
diff --git a/pkgs/by-name/lk/lk-jwt-service/package.nix b/pkgs/by-name/lk/lk-jwt-service/package.nix
index 94bb93e10664..739a386732eb 100644
--- a/pkgs/by-name/lk/lk-jwt-service/package.nix
+++ b/pkgs/by-name/lk/lk-jwt-service/package.nix
@@ -1,22 +1,32 @@
 {
   lib,
-  buildGoModule,
+  rustPlatform,
   fetchFromGitHub,
   nixosTests,
+  cacert,
 }:
 
-buildGoModule (finalAttrs: {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lk-jwt-service";
-  version = "0.4.4";
+  version = "0.8.0";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "element-hq";
     repo = "lk-jwt-service";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BwFcknSXC3uZfSlS0a420/WpUn/ji2m9x65zKi3bumE=";
+    hash = "sha256-xq73bH73wVtePtXdahyF5o7Fii1oUwPkjgrRYb0T62k=";
   };
 
-  vendorHash = "sha256-1D04GhXhGrOcRn8G+xY+3XEdgUBSWHis4DiKQ4gGNDw=";
+  cargoHash = "sha256-fWaeKuE9nr+yKT8ZInR79LDwwg1VsA2jdN/wdhtgln8=";
+
+  # Tests spawn a local webserver
+  __darwinAllowLocalNetworking = true;
+
+  checkInputs = [
+    cacert
+  ];
 
   passthru.tests = nixosTests.lk-jwt-service;
 
