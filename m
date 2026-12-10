From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/34] shtab: remove fish and zsh from closure
Date: Thu, 10 Dec 2026 02:44:47 +0000
Message-ID: <600131.patch.6c24b2a7c397@nixpkgs.nixlore.dev>
In-Reply-To: <600131@nixpkgs.nixlore.dev>
References: <600131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600131/commits/6c24b2a7c39757071c11b72d760b65c9a0f41526
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261210024447.qwpGk6XfjYLNRuKlU7aMqjdwnr-OhGLgGkmwzBEiOog@z>

See https://github.com/NixOS/nixpkgs/pull/553026#issuecomment-7572581822
---
 pkgs/development/python-modules/shtab/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/shtab/default.nix b/pkgs/development/python-modules/shtab/default.nix
index 36f58991b7e6..45c163b93209 100644
--- a/pkgs/development/python-modules/shtab/default.nix
+++ b/pkgs/development/python-modules/shtab/default.nix
@@ -12,6 +12,8 @@
   bashInteractive,
   fish,
   zsh,
+  shtab,
+  enableAllTests ? false,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -34,10 +36,12 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     bashInteractive
-    fish
     pytestCheckHook
     pytest-cov-stub
     versionCheckHook
+  ]
+  ++ lib.optionals enableAllTests [
+    fish
     zsh
   ];
 
@@ -50,6 +54,9 @@ buildPythonPackage (finalAttrs: {
         --zsh <("$out/bin/shtab" --print-own-completion zsh)
   '';
 
+  # Keep fish and zsh out of our closure to avoid making them mass rebuilds.
+  passthru.tests.full = shtab.override { enableAllTests = true; };
+
   meta = {
     description = "Automagic shell tab completion for Python CLI applications";
     mainProgram = "shtab";
