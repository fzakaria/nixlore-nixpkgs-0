From: "Willy Hille" <willy.hille@intenta.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] balena-cli: install `balena-compose-parser` binary into `@balena/compose-parser`
Date: Thu, 09 Jul 2026 14:42:44 +0000
Message-ID: <540010.patch.b60fec097126@nixpkgs.nixlore.dev>
In-Reply-To: <540010@nixpkgs.nixlore.dev>
References: <540010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540010/commits/b60fec097126ea92c298f3de51ee8add75d86505
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

required for `balena push` with docker compose files (multi container release), crashes with cryptic errors/stacktrace otherwise
---
 pkgs/by-name/ba/balena-cli/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/ba/balena-cli/package.nix b/pkgs/by-name/ba/balena-cli/package.nix
index 497df9719dc9..0fdf0fe2e09d 100644
--- a/pkgs/by-name/ba/balena-cli/package.nix
+++ b/pkgs/by-name/ba/balena-cli/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenv,
+  balena-compose-parser,
   buildNpmPackage,
   fetchFromGitHub,
   nodejs_24,
@@ -46,6 +47,10 @@ buildNpmPackage' rec {
     udev
   ];
 
+  postInstall = ''
+    cp ${lib.getExe balena-compose-parser} $out/lib/node_modules/balena-cli/node_modules/@balena/compose-parser/bin/
+  '';
+
   nativeInstallCheckInputs = [
     versionCheckHook
   ];
