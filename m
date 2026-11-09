From: "nartsisss" <nartsiss@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arnis: 3.3.0 -> 3.4.0
Date: Mon, 09 Nov 2026 00:14:36 +0000
Message-ID: <585190.patch.4cddef02c4ce@nixpkgs.nixlore.dev>
In-Reply-To: <585190@nixpkgs.nixlore.dev>
References: <585190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585190/commits/4cddef02c4ce14e47a8579411d5a57e049b10a2f
X-GitHub-Login: nartsisss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arnis/package.nix | 18 ++++++++++++++----
 1 file changed, 14 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/arnis/package.nix b/pkgs/by-name/ar/arnis/package.nix
index 07569b5b386c..98b19a9d79e6 100644
--- a/pkgs/by-name/ar/arnis/package.nix
+++ b/pkgs/by-name/ar/arnis/package.nix
@@ -8,22 +8,27 @@
   wrapGAppsHook4,
   webkitgtk_4_1,
   pkg-config,
+  aws-lc,
+  sqlite,
+  zstd,
   versionCheckHook,
   nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "arnis";
-  version = "3.3.0";
+  version = "3.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "louis-e";
     repo = "arnis";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fn2YGDJVb8ICfVOxVCUzPR+T+aYJr83e95O7YXxh+AE=";
+    hash = "sha256-oD61x47w1s8fzFYyzA7/NbIR0J7TXDiPnO71JjuQjF4=";
   };
 
-  cargoHash = "sha256-tPOHSiX7md/ga0+0ROB0Ar4/ZRW/Vifl/4XlxULOzbU=";
+  cargoHash = "sha256-+1S3RVZTFSkmw3FzS+h/Kiy/l4JhSGt8OreHQ6FfT9o=";
+
+  env.AWS_LC_SYS_USE_SYSTEM = true;
 
   nativeBuildInputs = [
     cargo-tauri.hook
@@ -34,7 +39,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wrapGAppsHook4
   ];
 
-  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
+  buildInputs = [
+    aws-lc
+    sqlite
+    zstd
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     webkitgtk_4_1
   ];
 
