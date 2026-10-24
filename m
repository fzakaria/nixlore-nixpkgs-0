From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n98-magerun2: use cacert bundle instead of vendored CA bundle
Date: Sat, 24 Oct 2026 23:19:27 +0000
Message-ID: <578559.patch.c9f88923dba1@nixpkgs.nixlore.dev>
In-Reply-To: <578559@nixpkgs.nixlore.dev>
References: <578559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578559/commits/c9f88923dba1d86eed3f848751e8b8d7a2865c9a
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5) with patchix
---
 pkgs/by-name/n9/n98-magerun2/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/n9/n98-magerun2/package.nix b/pkgs/by-name/n9/n98-magerun2/package.nix
index 894ac8c8ed0d..69dc2110501b 100644
--- a/pkgs/by-name/n9/n98-magerun2/package.nix
+++ b/pkgs/by-name/n9/n98-magerun2/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  cacert,
   fetchFromGitHub,
   php,
   versionCheckHook,
@@ -18,6 +19,11 @@ php.buildComposerProject2 (finalAttrs: {
 
   vendorHash = "sha256-QxsfjbneO7AwqkHx+qqbJvhV344r8TZreWhUeKxBTOE=";
 
+  postInstall = ''
+    rm $out/share/php/n98-magerun2/vendor/rmccue/requests/certificates/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt $out/share/php/n98-magerun2/vendor/rmccue/requests/certificates/cacert.pem
+  '';
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
