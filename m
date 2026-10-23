From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] itgmania: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 11:39:32 +0000
Message-ID: <577807.patch.cd1d84bca341@nixpkgs.nixlore.dev>
In-Reply-To: <577807@nixpkgs.nixlore.dev>
References: <577807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577807/commits/cd1d84bca341aa75371d29a87c0d28ecf784cc0c
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/it/itgmania/unwrapped.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/it/itgmania/unwrapped.nix b/pkgs/by-name/it/itgmania/unwrapped.nix
index c299a7e3c951..e477908fa7f9 100644
--- a/pkgs/by-name/it/itgmania/unwrapped.nix
+++ b/pkgs/by-name/it/itgmania/unwrapped.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  cacert,
   cmake,
   nasm,
   pkg-config,
@@ -63,6 +64,8 @@ stdenv.mkDerivation (finalAttrs: {
   postInstall = ''
     mkdir -p $out/share/icons/hicolor/scalable/apps/
     ln -s $out/itgmania/Data/logo.svg $out/share/icons/hicolor/scalable/apps/itgmania.svg
+    rm $out/itgmania/Data/ca-bundle.crt
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/itgmania/Data/ca-bundle.crt
   '';
 
   desktopItems = [
