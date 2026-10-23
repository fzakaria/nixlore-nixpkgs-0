From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] poptracker: use cacert bundle instead of vendored CA bundle
Date: Fri, 23 Oct 2026 11:35:13 +0000
Message-ID: <577800.patch.5dd0b666d993@nixpkgs.nixlore.dev>
In-Reply-To: <577800@nixpkgs.nixlore.dev>
References: <577800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577800/commits/5dd0b666d993bae0af952bbb88ef823924df011e
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Fable 5.1)
Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/po/poptracker/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/po/poptracker/package.nix b/pkgs/by-name/po/poptracker/package.nix
index 6f1cd256b20f..785600fef30a 100644
--- a/pkgs/by-name/po/poptracker/package.nix
+++ b/pkgs/by-name/po/poptracker/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  cacert,
   util-linux,
   SDL2,
   SDL2_ttf,
@@ -64,6 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
     install -m555 -Dt $out/bin build/*/poptracker
     install -m444 -Dt $out/share/poptracker assets/*
+    rm $out/share/poptracker/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/poptracker/cacert.pem
     wrapProgram $out/bin/poptracker --prefix PATH : ${
       lib.makeBinPath [
         which
