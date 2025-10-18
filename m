From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] rakudo: use versionCheckHook
Date: Sat, 18 Oct 2025 20:06:01 +0000
Message-ID: <453309.patch.81c6b1cd8eb7@nixpkgs.nixlore.dev>
In-Reply-To: <453309@nixpkgs.nixlore.dev>
References: <453309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453309/commits/81c6b1cd8eb75bb50c009c220a789e29314f2ca8
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/rakudo/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/rakudo/default.nix b/pkgs/development/interpreters/rakudo/default.nix
index 6c3a19c40078..76dd7ba163d2 100644
--- a/pkgs/development/interpreters/rakudo/default.nix
+++ b/pkgs/development/interpreters/rakudo/default.nix
@@ -4,6 +4,7 @@
   nqp,
   perl,
   stdenv,
+  versionCheckHook,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -25,6 +26,9 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-nqp=${lib.getExe nqp}"
   ];
 
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+
   meta = {
     description = "Raku implementation on top of Moar virtual machine";
     homepage = "https://rakudo.org";
