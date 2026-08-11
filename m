From: "William Fish" <william.michael.fish@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] walls: use writable home setup hook
Date: Tue, 11 Aug 2026 15:09:18 +0000
Message-ID: <551527.patch.818d43464e5d@nixpkgs.nixlore.dev>
In-Reply-To: <551527@nixpkgs.nixlore.dev>
References: <551527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551527/commits/818d43464e5df635234f11b04edd58f5a525234a
X-GitHub-Login: willfish
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Replace the custom preCheck HOME setup with writableTmpDirAsHomeHook scoped to package checks.

Issue: No ticket/issue
Assisted-by: OpenAI Codex (gpt-5.6-sol)
---
 pkgs/by-name/wa/walls/package.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/wa/walls/package.nix b/pkgs/by-name/wa/walls/package.nix
index e97641b060c6..7f04c515a09b 100644
--- a/pkgs/by-name/wa/walls/package.nix
+++ b/pkgs/by-name/wa/walls/package.nix
@@ -14,6 +14,7 @@
   libappindicator,
   libdbusmenu-gtk3,
   nix-update-script,
+  writableTmpDirAsHomeHook,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -40,6 +41,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   nativeBuildInputs = [ pkg-config ];
 
+  nativeCheckInputs = [ writableTmpDirAsHomeHook ];
+
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     gtk3
     gdk-pixbuf
@@ -59,12 +62,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "tui_with_pty_exits_cleanly_on_quit"
   ];
 
-  # Config/state paths expand under HOME; point at TMPDIR in the sandbox.
-  preCheck = ''
-    export HOME="$TMPDIR/walls-test-home"
-    mkdir -p "$HOME"
-  '';
-
   postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
     mkdir -p $out/share/icons/hicolor/scalable/apps $out/share/applications
     cp assets/icons/walls-tray.svg $out/share/icons/hicolor/scalable/apps/walls.svg
