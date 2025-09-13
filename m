From: "Lukas Wurzinger" <lukas@wrz.one>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] music-discord-rpc: 0.5.1 -> 0.6.1
Date: Sat, 13 Sep 2025 16:47:00 +0000
Message-ID: <442666.patch.d7365a3e3544@nixpkgs.nixlore.dev>
In-Reply-To: <442666@nixpkgs.nixlore.dev>
References: <442666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442666/commits/d7365a3e3544ca36acc8329a5632337690a19754
X-GitHub-Login: lukaswrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mu/music-discord-rpc/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/mu/music-discord-rpc/package.nix b/pkgs/by-name/mu/music-discord-rpc/package.nix
index 0fd4e53369e1..46123aea3aaf 100644
--- a/pkgs/by-name/mu/music-discord-rpc/package.nix
+++ b/pkgs/by-name/mu/music-discord-rpc/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "music-discord-rpc";
-  version = "0.5.1";
+  version = "0.6.1";
 
   src = fetchFromGitHub {
     owner = "patryk-ku";
     repo = "music-discord-rpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tPIm07q5HWosqhA3zefyuwM+fIztNZe1sSpB/NmUIoE=";
+    hash = "sha256-+MSrGrnjkyLTCqQiSC2OIGAMgA2oLFqvUtud0kwTTGA=";
   };
 
-  cargoHash = "sha256-3MJAvCc0ekUQ+eM5n8MdPNxXJWUgV76vi/Rq7GhhEPE=";
+  cargoHash = "sha256-Waw/7ErijLSq1RYtjlmtjP8vHYl3wXmRAXvGvH3wOZA=";
 
   nativeBuildInputs = [
     pkg-config
@@ -32,8 +32,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postInstall = ''
     mkdir --parents $out/etc/systemd/user
-    substitute $src/mpris-discord-rpc.service $out/etc/systemd/user/mpris-discord-rpc.service \
-      --replace-fail /usr/bin/mpris-discord-rpc $out/bin/mpris-discord-rpc
+    substitute music-discord-rpc.service $out/etc/systemd/user/music-discord-rpc.service \
+      --replace-fail /usr/bin/music-discord-rpc $out/bin/music-discord-rpc
   '';
 
   meta = {
@@ -42,6 +42,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/patryk-ku/music-discord-rpc/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.lukaswrz ];
-    mainProgram = "mpris-discord-rpc";
+    mainProgram = "music-discord-rpc";
   };
 })
