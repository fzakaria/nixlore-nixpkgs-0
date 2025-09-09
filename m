From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lazyjj: 0.5.0 -> 0.6.0
Date: Tue, 09 Sep 2025 20:28:11 +0000
Message-ID: <441579.patch.9e9eb3553a7a@nixpkgs.nixlore.dev>
In-Reply-To: <441579@nixpkgs.nixlore.dev>
References: <441579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441579/commits/9e9eb3553a7a05571154d0421661928191a7f10c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Cretezy/lazyjj/compare/v0.5.0...v0.6.0

Changelog: https://github.com/Cretezy/lazyjj/releases/tag/v0.6.0
---
 pkgs/by-name/la/lazyjj/package.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/la/lazyjj/package.nix b/pkgs/by-name/la/lazyjj/package.nix
index f20a7097d368..2a56c13eb68f 100644
--- a/pkgs/by-name/la/lazyjj/package.nix
+++ b/pkgs/by-name/la/lazyjj/package.nix
@@ -8,16 +8,23 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lazyjj";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "Cretezy";
     repo = "lazyjj";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Pz2q+uyr8r5G5Zs5mC/nvHdK6hTpiLBzjgUmvd5dwZw=";
+    hash = "sha256-BmME+LpYv3Ynpbo/k9pA5qcNmv7XLPXasPvHW4QalwY=";
   };
 
-  cargoHash = "sha256-70xKyzRFMyAKhSwEsdNBK2afs0UpVoTvIXuQJgeqYY8=";
+  postPatch = ''
+    substituteInPlace Cargo.toml \
+      --replace-fail \
+        'version = "0.5.0"' \
+        'version = "0.6.0"'
+  '';
+
+  cargoHash = "sha256-bQNLhQAUw2JgThC+RiNC5ap8D6a4JgflV2whXKu7QF8=";
 
   nativeBuildInputs = [ makeWrapper ];
 
@@ -34,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     versionCheckHook
   ];
   versionCheckProgramArg = "--version";
+  doInstallCheck = true;
 
   meta = {
     description = "TUI for Jujutsu/jj";
