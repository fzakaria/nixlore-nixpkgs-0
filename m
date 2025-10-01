From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] pretix.plugins.sepadebit: 2.6.0 -> 2.7.0
Date: Wed, 01 Oct 2025 01:25:13 +0000
Message-ID: <447623.patch.0bdbb8d4d662@nixpkgs.nixlore.dev>
In-Reply-To: <447623@nixpkgs.nixlore.dev>
References: <447623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447623/commits/0bdbb8d4d66264d7a892f2e97ceccbb183e28426
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/pretix/plugins/sepadebit/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/plugins/sepadebit/package.nix b/pkgs/by-name/pr/pretix/plugins/sepadebit/package.nix
index d5ad04b3da56..cdcfe017b7bb 100644
--- a/pkgs/by-name/pr/pretix/plugins/sepadebit/package.nix
+++ b/pkgs/by-name/pr/pretix/plugins/sepadebit/package.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage rec {
   pname = "pretix-sepadebit";
-  version = "2.6.0";
+  version = "2.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix-sepadebit";
     tag = "v${version}";
-    hash = "sha256-o4HVPuSpYIFjxmYuL+IsJJDkv+4ARuvaDqPjxWxlhMg=";
+    hash = "sha256-Xnp7aic+Xf4wJzJbWqhsfMajT4AOQGQMIGIewJ5B37o=";
   };
 
   build-system = [
@@ -55,6 +55,12 @@ buildPythonPackage rec {
     export DJANGO_SETTINGS_MODULE=pretix.testutils.settings
   '';
 
+  disabledTests = [
+    # https://github.com/pretix/pretix-sepadebit/issues/69
+    "test_mail_context"
+    "test_call_mail_context"
+  ];
+
   meta = with lib; {
     description = "Plugin to receive payments via SEPA direct debit";
     homepage = "https://github.com/pretix/pretix-sepadebit";
