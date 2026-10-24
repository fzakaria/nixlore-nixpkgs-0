From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pur: use cacert bundle instead of vendored CA bundle
Date: Sat, 24 Oct 2026 02:38:40 +0000
Message-ID: <578141.patch.16fe207b0d6d@nixpkgs.nixlore.dev>
In-Reply-To: <578141@nixpkgs.nixlore.dev>
References: <578141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578141/commits/16fe207b0d6dacb701e332b0e54e8bf9dd3f9fba
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Claude Opus 5.5 <noreply@anthropic.com>
---
 pkgs/by-name/pu/pur/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/pu/pur/package.nix b/pkgs/by-name/pu/pur/package.nix
index ccef7e0df538..e2b5b975c335 100644
--- a/pkgs/by-name/pu/pur/package.nix
+++ b/pkgs/by-name/pu/pur/package.nix
@@ -2,6 +2,7 @@
   lib,
   python3,
   fetchFromGitHub,
+  cacert,
 }:
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
@@ -20,6 +21,12 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
 
   dependencies = with python3.pkgs; [ click ];
 
+  postInstall = ''
+    rm $out/${python3.sitePackages}/pur/packages/pip/_vendor/certifi/cacert.pem
+    ln -s ${cacert}/etc/ssl/certs/ca-bundle.crt \
+      $out/${python3.sitePackages}/pur/packages/pip/_vendor/certifi/cacert.pem
+  '';
+
   nativeCheckInputs = with python3.pkgs; [ pytestCheckHook ];
 
   pythonImportsCheck = [ "pur" ];
