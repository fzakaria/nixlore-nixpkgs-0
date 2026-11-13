From: "1sixth" <1sixth@azc.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv-handler: honor PATH overrides
Date: Fri, 13 Nov 2026 10:04:03 +0000
Message-ID: <587591.patch.3b58e85255d5@nixpkgs.nixlore.dev>
In-Reply-To: <587591@nixpkgs.nixlore.dev>
References: <587591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587591/commits/3b58e85255d51e0bbefd9767c08ae6f58b575ad3
X-GitHub-Login: 1sixth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use `--suffix PATH` so mpv and yt-dlp in PATH take precedence.

Assisted-by: Codex (gpt-6-astra)
---
 pkgs/by-name/mp/mpv-handler/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mpv-handler/package.nix b/pkgs/by-name/mp/mpv-handler/package.nix
index 3c9190cec791..a549b502a5a5 100644
--- a/pkgs/by-name/mp/mpv-handler/package.nix
+++ b/pkgs/by-name/mp/mpv-handler/package.nix
@@ -2,7 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  makeWrapper,
+  makeBinaryWrapper,
   mpv,
   yt-dlp,
   nix-update-script,
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [ makeBinaryWrapper ];
 
   postInstall = ''
     install -Dm644 share/linux/mpv-handler.desktop -t $out/share/applications/
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     install -Dm644 share/linux/config.toml -t $out/share/doc/mpv-handler/
 
     wrapProgram $out/bin/mpv-handler \
-      --prefix PATH : ${
+      --suffix PATH : ${
         lib.makeBinPath [
           mpv
           yt-dlp
@@ -41,6 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   meta = {
     description = "Play website videos and songs with mpv & yt-dlp";
     homepage = "https://github.com/akiirui/mpv-handler";
+    changelog = "https://github.com/akiirui/mpv-handler/releases/tag/v${finalAttrs.version}";
     mainProgram = "mpv-handler";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ lonerOrz ];
