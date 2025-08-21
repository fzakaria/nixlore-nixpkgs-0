From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.google-cloud-kms: skip bulk updates
Date: Thu, 21 Aug 2025 23:32:46 +0000
Message-ID: <435709.patch.856dfa14f410@nixpkgs.nixlore.dev>
In-Reply-To: <435709@nixpkgs.nixlore.dev>
References: <435709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435709/commits/856dfa14f410f60ecd3dbb6f04f57af038cbdde4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

see https://github.com/NixOS/nixpkgs/pull/435351
---
 pkgs/development/python-modules/google-cloud-kms/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/google-cloud-kms/default.nix b/pkgs/development/python-modules/google-cloud-kms/default.nix
index b671e36c0c90..508a28a22356 100644
--- a/pkgs/development/python-modules/google-cloud-kms/default.nix
+++ b/pkgs/development/python-modules/google-cloud-kms/default.nix
@@ -59,6 +59,9 @@ buildPythonPackage rec {
     rev-prefix = "google-cloud-kms-v";
   };
 
+  # picks the wrong tag
+  passthru.skipBulkUpdate = true;
+
   meta = {
     description = "Cloud Key Management Service (KMS) API API client library";
     homepage = "https://github.com/googleapis/google-cloud-python/tree/main/packages/google-cloud-kms";
