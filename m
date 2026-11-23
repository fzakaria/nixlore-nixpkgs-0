From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awscli2: use certifi for the CA bundle
Date: Mon, 23 Nov 2026 18:58:09 +0000
Message-ID: <592216.patch.7d706746806e@nixpkgs.nixlore.dev>
In-Reply-To: <592216@nixpkgs.nixlore.dev>
References: <592216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592216/commits/7d706746806e3d242db46535504a0e612c419cc0
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5)
---
 pkgs/by-name/aw/awscli2/package.nix         |  2 +-
 pkgs/by-name/aw/awscli2/system-ca-bundle.py | 15 ---------------
 2 files changed, 1 insertion(+), 16 deletions(-)
 delete mode 100644 pkgs/by-name/aw/awscli2/system-ca-bundle.py

diff --git a/pkgs/by-name/aw/awscli2/package.nix b/pkgs/by-name/aw/awscli2/package.nix
index 64bc0e4ca03e..40a25865646d 100644
--- a/pkgs/by-name/aw/awscli2/package.nix
+++ b/pkgs/by-name/aw/awscli2/package.nix
@@ -86,7 +86,6 @@ py.pkgs.buildPythonApplication (finalAttrs: {
     sed -i '/pip>=/d' requirements/bootstrap.txt
 
     ln -sf ${cacert}/etc/ssl/certs/ca-no-trust-rules-bundle.crt awscli/botocore/cacert.pem
-    cat ${./system-ca-bundle.py} >> awscli/botocore/httpsession.py
   '';
 
   nativeBuildInputs = [
@@ -99,6 +98,7 @@ py.pkgs.buildPythonApplication (finalAttrs: {
 
   dependencies = with py.pkgs; [
     awscrt
+    certifi
     colorama
     distro
     docutils
diff --git a/pkgs/by-name/aw/awscli2/system-ca-bundle.py b/pkgs/by-name/aw/awscli2/system-ca-bundle.py
deleted file mode 100644
index 12f52a7a1d6b..000000000000
--- a/pkgs/by-name/aw/awscli2/system-ca-bundle.py
+++ /dev/null
@@ -1,15 +0,0 @@
-
-# appended to awscli/botocore/httpsession.py by nixpkgs
-_nix_upstream_where = where
-
-
-def where():
-    for path in (
-        os.environ.get("NIX_SSL_CERT_FILE"),
-        os.environ.get("SSL_CERT_FILE"),
-        "/etc/ssl/certs/ca-certificates.crt",
-        "/etc/ssl/cert.pem",
-    ):
-        if path and os.path.isfile(path):
-            return path
-    return _nix_upstream_where()
