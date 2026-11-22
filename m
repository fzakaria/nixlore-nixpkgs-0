From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treemd: 0.10.0 -> 0.11.0
Date: Sun, 22 Nov 2026 08:34:19 +0000
Message-ID: <591641.patch.6f775f72eb24@nixpkgs.nixlore.dev>
In-Reply-To: <591641@nixpkgs.nixlore.dev>
References: <591641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591641/commits/6f775f72eb24b80f0ff1f7d90a507ea4005d1b66
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/treemd/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/treemd/package.nix b/pkgs/by-name/tr/treemd/package.nix
index 100df233e86a..a6394941496b 100644
--- a/pkgs/by-name/tr/treemd/package.nix
+++ b/pkgs/by-name/tr/treemd/package.nix
@@ -4,13 +4,14 @@
   fetchFromGitHub,
   pkg-config,
   oniguruma,
+  stdenv,
   versionCheckHook,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "treemd";
-  version = "0.10.0";
+  version = "0.11.0";
 
   __structuredAttrs = true;
 
@@ -18,15 +19,20 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Epistates";
     repo = "treemd";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5zbYuyXdccq+cr/b3JLuaC6uE6YCWowW9j0a7Hyv3Wo=";
+    hash = "sha256-55HsSUYOmnxIoPCZ9hLMg3Tb9ywEnyxzMNjXMg8B4ZQ=";
   };
 
-  cargoHash = "sha256-tFNEytLFpB990yAc632qwPwVXtYHhAe4zL6rdDxmr+I=";
+  cargoHash = "sha256-RW/a4j+sZ4r1RZCJty+IPUPSs4khQuTVrkZ+cWS1hvo=";
 
   nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [ oniguruma ];
 
+  checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    # FSEvents cannot start a stream inside the Darwin build sandbox
+    "--skip=tui::watcher::tests::only_events_for_the_watched_file_count"
+  ];
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
