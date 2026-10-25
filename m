From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] civicrm: use cacert bundle instead of vendored CA bundle
Date: Sun, 25 Oct 2026 00:51:03 +0000
Message-ID: <578577.patch.500cec8bf418@nixpkgs.nixlore.dev>
In-Reply-To: <578577@nixpkgs.nixlore.dev>
References: <578577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578577/commits/500cec8bf4181b2cae5492574ca00c70ff6461b0
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/by-name/ci/civicrm/package.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/by-name/ci/civicrm/package.nix b/pkgs/by-name/ci/civicrm/package.nix
index 4f54a6861472..04debc669e0e 100644
--- a/pkgs/by-name/ci/civicrm/package.nix
+++ b/pkgs/by-name/ci/civicrm/package.nix
@@ -2,6 +2,7 @@
   lib,
   php,
   fetchFromGitHub,
+  cacert,
 }:
 php.buildComposerProject2 (finalAttrs: {
   pname = "civicrm-core";
@@ -27,6 +28,16 @@ php.buildComposerProject2 (finalAttrs: {
     runHook postInstall
   '';
 
+  # CA_Config_Curl reads cacert.pem only on Windows, but the output still ships it.
+  postInstall = ''
+    for f in \
+      $out/vendor/totten/ca-config/src/CA/Config/cacert.pem \
+      $out/share/php/civicrm-core/vendor/totten/ca-config/src/CA/Config/cacert.pem; do
+      rm $f
+      ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $f
+    done
+  '';
+
   meta = {
     homepage = "https://civicrm.org/";
     changelog = "https://download.civicrm.org/release/${finalAttrs.version}";
