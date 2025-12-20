From: "HHR2020" <76608828+HHR2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-verge-rev: 2.4.3 -> 2.4.4
Date: Sat, 20 Dec 2025 09:26:25 +0000
Message-ID: <472644.patch.4fe2d38837c9@nixpkgs.nixlore.dev>
In-Reply-To: <472644@nixpkgs.nixlore.dev>
References: <472644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472644/commits/4fe2d38837c9808fd394f565d2915aaa35059a25
X-GitHub-Login: HHR2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-verge-rev/package.nix   |  9 +++++----
 pkgs/by-name/cl/clash-verge-rev/service.nix   | 20 ++++++++++---------
 pkgs/by-name/cl/clash-verge-rev/unwrapped.nix | 11 ----------
 3 files changed, 16 insertions(+), 24 deletions(-)

diff --git a/pkgs/by-name/cl/clash-verge-rev/package.nix b/pkgs/by-name/cl/clash-verge-rev/package.nix
index 5cd94a72e5a6..9caf1b443104 100644
--- a/pkgs/by-name/cl/clash-verge-rev/package.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/package.nix
@@ -12,17 +12,18 @@
 }:
 let
   pname = "clash-verge-rev";
-  version = "2.4.3";
+  # Please keep service version in sync with the client
+  version = "2.4.4";
 
   src = fetchFromGitHub {
     owner = "clash-verge-rev";
     repo = "clash-verge-rev";
     tag = "v${version}";
-    hash = "sha256-GmoeOLKxdW1x6PHtslwNPVq8wDWA413NHA/VeDRb4mA=";
+    hash = "sha256-on09EX1T66aTpAd4hj6HnPwhd1S+r8zviIKg/Ijr2dg=";
   };
 
-  pnpm-hash = "sha256-qDwXPTfh1yOlugZe1UPUMKRyZOSagG4lX2eiFACgHRw=";
-  vendor-hash = "sha256-z5xVbqh+CiaTDtAx2VPQ4UjliYnV44tdp3pS8vzb1K4=";
+  pnpm-hash = "sha256-aSv8MIu1/p3p8pOG6R8SzZ1L8LI2JtbO2htgXfsWVbM=";
+  vendor-hash = "sha256-o5dGjbRiOIepaxdQrzJVyRhTVw2I8Dsa2TXdnlRcCCY=";
 
   service = callPackage ./service.nix {
     inherit
diff --git a/pkgs/by-name/cl/clash-verge-rev/service.nix b/pkgs/by-name/cl/clash-verge-rev/service.nix
index 62fb4f588d49..71abf60ec6c9 100644
--- a/pkgs/by-name/cl/clash-verge-rev/service.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/service.nix
@@ -7,25 +7,27 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clash-verge-service-ipc";
-  version = "2.0.21";
+  # Make sure it matches the version of clash_verge_rev_ipc referenced in clash-verge-rev
+  version = "2.0.26";
 
   src = fetchFromGitHub {
     owner = "clash-verge-rev";
     repo = "clash-verge-service-ipc";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-9c9fM1l31NbY//Ri50Ql60BWWgISjMWj72ABixRaXvM=";
+    # Use revision because version tag will be removed when a new version comes out.
+    rev = "37b9964a9bce767b5b95ea2be75613b23400c9f0";
+    hash = "sha256-gc6SAjM248y3rIBDJYPAY4BCzkzZQVEws0M3CEDCdME=";
   };
 
   postPatch = ''
     # set socket path for service and test respectively
-    substituteInPlace src/lib.rs \
-      --replace-fail "/tmp/verge/clash-verge-service.sock" "/run/clash-verge-rev/service.sock" \
-      --replace-fail "/tmp/verge/clash-verge-service-test.sock" "$sourceRoot/clash-verge-service-test.sock"
-    substituteInPlace tests/test_start_permissions.rs \
-      --replace-fail "owner_perm | group_perm | other_perm" "0o0755"
+    sed -i "/not(feature = \"test\")))]/{n;s|/tmp/verge/clash-verge-service.sock|/run/clash-verge-rev/service.sock|}" src/lib.rs
+    sed -i "/feature = \"test\", unix/{n;s|/tmp/verge/clash-verge-service.sock|$PWD/clash-verge-service-test.sock|}" src/lib.rs
+    # set 755 permission on /run/clash-verge-rev/
+    substituteInPlace src/core/server.rs \
+      --replace-fail "dir_path, Permissions::from_mode(0o777)" "dir_path, Permissions::from_mode(0o755)"
   '';
 
-  cargoHash = "sha256-UbNN3uFu5anQV+3KMFPNnGrCDQTGb4uC9K83YghfQgY=";
+  cargoHash = "sha256-31TzRk6kTSZMDy+EtjDHG9hScurlm9DL+neAbD6RgpU=";
 
   buildFeatures = [
     "standalone"
diff --git a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
index 843c3f572a24..b644d1713b7b 100644
--- a/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
+++ b/pkgs/by-name/cl/clash-verge-rev/unwrapped.nix
@@ -8,7 +8,6 @@
   vendor-hash,
 
   rustPlatform,
-  fetchpatch,
 
   cargo-tauri,
   jq,
@@ -31,9 +30,6 @@ rustPlatform.buildRustPackage {
   inherit version src meta;
   pname = "${pname}-unwrapped";
 
-  cargoRoot = "src-tauri";
-  buildAndTestSubdir = "src-tauri";
-
   cargoHash = vendor-hash;
 
   pnpmDeps = fetchPnpmDeps {
@@ -51,13 +47,6 @@ rustPlatform.buildRustPackage {
     OPENSSL_NO_VENDOR = 1;
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://github.com/clash-verge-rev/clash-verge-rev/commit/645b92bc2815fe55bbc827907bff0edbfee48674.patch";
-      hash = "sha256-BH0SvVofW6YJ3e/LOHojisenMwcxYfm3gG/dbxvYBMs=";
-    })
-  ];
-
   postPatch = ''
     # We disable the option to try to use the bleeding-edge version of mihomo
     # If you need a newer version, you can override the mihomo input of the wrapped package
