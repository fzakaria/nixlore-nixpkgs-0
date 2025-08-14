From: "Christoph Heiss" <christoph@c8h4.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scmpuff: 0.5.0 -> 0.6.0
Date: Thu, 14 Aug 2025 22:16:42 +0000
Message-ID: <433801.patch.1c775c9ccdf7@nixpkgs.nixlore.dev>
In-Reply-To: <433801@nixpkgs.nixlore.dev>
References: <433801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433801/commits/1c775c9ccdf7f81c06501395c5f6b7c0941cad42
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some quality-of-life changes to the module are also done:

- use `finalAttrs` pattern instead of `rec`
- update meta.description
- add meta.changelog

Signed-off-by: Christoph Heiss <christoph@c8h4.io>
---
 pkgs/by-name/sc/scmpuff/package.nix | 26 +++++++++++++++++---------
 1 file changed, 17 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sc/scmpuff/package.nix b/pkgs/by-name/sc/scmpuff/package.nix
index cbc5be6638b8..b4ae7cc275f8 100644
--- a/pkgs/by-name/sc/scmpuff/package.nix
+++ b/pkgs/by-name/sc/scmpuff/package.nix
@@ -5,34 +5,42 @@
   versionCheckHook,
 }:
 
-buildGoModule rec {
+buildGoModule (finalAttrs: {
   pname = "scmpuff";
-  version = "0.5.0";
+  version = "0.6.0";
 
   src = fetchFromGitHub {
     owner = "mroth";
     repo = "scmpuff";
-    rev = "v${version}";
-    sha256 = "sha256-+L0W+M8sZdUSCWj9Ftft1gkRRfWMHdxon2xNnotx8Xs=";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-c8F7BgjbR/w2JH8lE2t93s8gj6cWbTQGIkgYTQp9R3U=";
   };
 
-  vendorHash = "sha256-7WHVSEz3y1nxWfbxkzkfHhINLC8+snmWknHyUUpNy7c=";
+  vendorHash = "sha256-7xSMToc5rlxogS0N9H6siauu8i33zUA5/omqXAszDOg=";
 
   ldflags = [
     "-s"
     "-w"
-    "-X main.VERSION=${version}"
+    # see .goreleaser.yml in the repository
+    "-X main.version=${finalAttrs.version}"
+    "-X main.commit=${finalAttrs.src.rev}"
+    "-X main.date=1970-01-01T00:00:00Z"
+    "-X main.builtBy=nixpkgs"
+    "-X main.treeState=clean"
   ];
 
+  strictDeps = true;
+
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
-  versionCheckProgramArg = "version";
+  versionCheckProgramArg = "--version";
 
   meta = with lib; {
-    description = "Add numbered shortcuts to common git commands";
+    description = "Numeric file shortcuts for common git commands";
     homepage = "https://github.com/mroth/scmpuff";
+    changelog = "https://github.com/mroth/scmpuff/releases/tag/v${finalAttrs.version}";
     license = licenses.mit;
     maintainers = with maintainers; [ cpcloud ];
     mainProgram = "scmpuff";
   };
-}
+})
