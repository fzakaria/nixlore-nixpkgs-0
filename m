From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <opensource@vlaci.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] git-agecrypt: 0-unstable-2024-03-11 -> 0.6.0
Date: Sun, 18 Oct 2026 19:19:09 +0000
Message-ID: <575717.patch.46512c02bbed@nixpkgs.nixlore.dev>
In-Reply-To: <575717@nixpkgs.nixlore.dev>
References: <575717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575717/commits/46512c02bbed7bc3c858195c77cfc255b714c326
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this is a tagged version, added `versionCheckHook` and also
nix-update-script.

Git is needed only for the tests, so it is moved to `nativeCheckInputs`

Changelog: https://github.com/vlaci/git-agecrypt/blob/v0.6.0/CHANGELOG.md
---
 pkgs/by-name/gi/git-agecrypt/package.nix | 26 +++++++++++++++---------
 1 file changed, 16 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/gi/git-agecrypt/package.nix b/pkgs/by-name/gi/git-agecrypt/package.nix
index d0cc66b65549..5167e8278503 100644
--- a/pkgs/by-name/gi/git-agecrypt/package.nix
+++ b/pkgs/by-name/gi/git-agecrypt/package.nix
@@ -6,36 +6,42 @@
   git,
   pkg-config,
   zlib,
+  versionCheckHook,
+  nix-update-script,
 }:
 
-rustPlatform.buildRustPackage {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "git-agecrypt";
-  version = "0-unstable-2024-03-11";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "vlaci";
     repo = "git-agecrypt";
-    rev = "126be86c515466c5878a60561f754a9ab4af6ee8";
-    hash = "sha256-cmnBW/691mmLHq8tWpD3+zwCf7Wph5fcVdSxQGxqd1k=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-tN5APSipMAS/vFQV9SsFlTGA8K4eF2U10kBVAzp1z/E=";
   };
 
-  cargoHash = "sha256-71puTOjuV3egkip8pbiYbKxfhoZYtnirp4NrgiXR13I=";
+  cargoHash = "sha256-xeucrpQb/fVN5XzPvr1VAR82/kAzj4DphdtqQUAzWpI=";
 
-  nativeBuildInputs = [
-    pkg-config
-    git
-  ];
+  nativeBuildInputs = [ pkg-config ];
 
   buildInputs = [
     libgit2
     zlib
   ];
 
+  nativeCheckInputs = [ git ];
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Alternative to git-crypt using age instead of GPG";
     homepage = "https://github.com/vlaci/git-agecrypt";
+    changelog = "https://github.com/vlaci/git-agecrypt/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mpl20;
     maintainers = with lib.maintainers; [ kuznetsss ];
     mainProgram = "git-agecrypt";
   };
-}
+})
