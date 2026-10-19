From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] nix-inspect: use nix 2.35, switch to maintained fork from rszyma
Date: Mon, 19 Oct 2026 21:16:51 +0000
Message-ID: <576127.patch.db5a87af298a@nixpkgs.nixlore.dev>
In-Reply-To: <576127@nixpkgs.nixlore.dev>
References: <576127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576127/commits/db5a87af298a6f94f8f3670237b9ba87c0e7276c
X-GitHub-Login: xokdvium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The upstream hasn't even been updated to 2.30 even though the PR
was open since last year [1]. I'd be inclined to fully drop this
but @rszyma seems to want to keep the project alive and has updated
it to nix 2.35, so seems fine to switch for now.

Co-authored-by: Yifei Sun <ysun@hey.com>

[1] https://github.com/bluskript/nix-inspect/pull/25
---
 pkgs/by-name/ni/nix-inspect/package.nix | 29 ++++++++++---------------
 1 file changed, 12 insertions(+), 17 deletions(-)

diff --git a/pkgs/by-name/ni/nix-inspect/package.nix b/pkgs/by-name/ni/nix-inspect/package.nix
index f1563fca7d59..ddc336cde920 100644
--- a/pkgs/by-name/ni/nix-inspect/package.nix
+++ b/pkgs/by-name/ni/nix-inspect/package.nix
@@ -9,22 +9,25 @@
   meson,
   ninja,
   stdenv,
-  fetchpatch2,
 }:
 let
-  nixComponents = nixVersions.nixComponents_2_31;
+  nixComponents = nixVersions.nixComponents_2_35;
+
+  # Maintained fork of the original project from bluskript/nix-inspect
   src = fetchFromGitHub {
-    owner = "bluskript";
+    owner = "rszyma";
     repo = "nix-inspect";
-    rev = "2938c8e94acca6a7f1569f478cac6ddc4877558e";
-    hash = "sha256-ArwdTtlIje7yOTblkZs4aQ1+HBtEwJKkfKOiA9tY8nA=";
+    rev = "975d2a97ccca17f2890820d47d34b436a723233d";
+    hash = "sha256-r8BqSevdYFm5RfbFAaHbXzWaj8YvoLZYmhfbhTDlCdA=";
   };
 
+  version = "0.1.2-unstable-2026-09-12";
+
   workerPackage = stdenv.mkDerivation {
     inherit src;
 
     pname = "nix-inspect-worker";
-    version = "0.1.2-unstable-2025-08-14";
+    inherit version;
     postPatch = ''
       cd worker
     '';
@@ -35,14 +38,6 @@ let
       pkg-config
     ];
 
-    patches = [
-      # Upgrade to Nix 2.30 - https://github.com/bluskript/nix-inspect/pull/25
-      (fetchpatch2 {
-        url = "https://github.com/bluskript/nix-inspect/commit/af4dd48d69f399c7b7e3f07d5268ade606a91f22.patch";
-        hash = "sha256-ipyT/zr+CEZi8EPk6Tw8V58ukUdmrtXRn+H32Y7Csuw=";
-      })
-    ];
-
     buildInputs = [
       boost
       nlohmann_json
@@ -59,7 +54,7 @@ in
 rustPlatform.buildRustPackage {
   inherit src;
   pname = "nix-inspect";
-  version = "0.1.2";
+  inherit version;
 
   cargoHash = "sha256-3FTlbWSA0SKCfunQDdXu9g2aQAdAIfOTq5qJbzrRPjc=";
 
@@ -67,12 +62,12 @@ rustPlatform.buildRustPackage {
 
   postPatch = ''
     substituteInPlace src/workers.rs \
-      --replace-fail 'env!("WORKER_BINARY_PATH")' '"${workerPackage}/bin/nix-inspect"'
+      --replace-fail 'env!("WORKER_BINARY_PATH")' '"${workerPackage}/bin/nix-inspect-worker"'
   '';
 
   meta = {
     description = "Interactive TUI for inspecting nix configs and other expressions";
-    homepage = "https://github.com/bluskript/nix-inspect";
+    homepage = "https://github.com/rszyma/nix-inspect";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ blusk ];
     platforms = lib.platforms.unix;
