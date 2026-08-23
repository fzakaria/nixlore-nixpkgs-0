From: "Dimitar Nestorov" <8790386+dimitarnestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terminal-notifier: 2.0.0 -> 3.1.0
Date: Sun, 23 Aug 2026 16:24:53 +0000
Message-ID: <555789.patch.d67c6f209075@nixpkgs.nixlore.dev>
In-Reply-To: <555789@nixpkgs.nixlore.dev>
References: <555789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555789/commits/d67c6f2090750e686c66054cd74960d1de935561
X-GitHub-Login: DimitarNestorov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/release-notes/rl-2611.section.md          |  2 ++
 pkgs/by-name/te/terminal-notifier/package.nix | 11 +++++++++--
 2 files changed, 11 insertions(+), 2 deletions(-)

diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
index a7e1bd2c8a94..7d596818639d 100644
--- a/doc/release-notes/rl-2611.section.md
+++ b/doc/release-notes/rl-2611.section.md
@@ -157,6 +157,8 @@
 
 - `vimacs` has been removed, as it has not been maintained in 10 years and was built for an old version of vim (6.0).
 
+- `terminal-notifier` was updated from version 2.0.0 to version 3.1.0 which adds native support for Apple silicon. See the "[Differences from version 2](https://github.com/julienXX/terminal-notifier#differences-from-version-2)" for more details.
+
 - The deprecated `appimageTools.extractType1`, `appimageTools.extractType2`, and `appimageTools.wrapType1` aliases now emit warnings. Use `appimageTools.extract` and `appimageTools.wrapType2` instead.
 
 - netbox plugins have been moved from the python3Packages to the netboxPlugins package set.
diff --git a/pkgs/by-name/te/terminal-notifier/package.nix b/pkgs/by-name/te/terminal-notifier/package.nix
index e67ee46020da..f92bac51161d 100644
--- a/pkgs/by-name/te/terminal-notifier/package.nix
+++ b/pkgs/by-name/te/terminal-notifier/package.nix
@@ -5,17 +5,18 @@
   makeBinaryWrapper,
   stdenv,
   xcbuildHook,
+  rcodesign,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "terminal-notifier";
-  version = "2.0.0";
+  version = "3.1.0";
 
   src = fetchFromGitHub {
     owner = "julienXX";
     repo = "terminal-notifier";
     tag = finalAttrs.version;
-    hash = "sha256-Hd9cI3R2nQK2deBb5CBYz4DTHAEcO4vzqtA5qZwa1Ao=";
+    hash = "sha256-VnXGC8Yq7WoLPPMyn0MdwJ+evCk3lDoSznDF+MJI2lM=";
   };
 
   __structuredAttrs = true;
@@ -26,6 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     ibtool
     makeBinaryWrapper
     xcbuildHook
+    rcodesign
   ];
 
   xcbuildFlags = [
@@ -46,6 +48,11 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
+  # Notifications require that the app bundle be codesigned (beyond the linker-signing that happens automatically for the executable)
+  postFixup = ''
+    rcodesign sign "$out/Applications/terminal-notifier.app"
+  '';
+
   meta = {
     description = "Send macOS User Notifications from the command-line";
     homepage = "https://github.com/julienXX/terminal-notifier";
