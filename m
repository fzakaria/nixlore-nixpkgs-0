From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] python3Packages.imapclient: 4.0.1 -> 4.1.0
Date: Wed, 23 Sep 2026 18:14:35 +0000
Message-ID: <566282.patch.c669b87edf98@nixpkgs.nixlore.dev>
In-Reply-To: <566282@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282/commits/c669b87edf98e4842f95f83571abeab1c72fcf6f
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/imapclient/default.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/imapclient/default.nix b/pkgs/development/python-modules/imapclient/default.nix
index 5288b5366ef3..4883f718a4c7 100644
--- a/pkgs/development/python-modules/imapclient/default.nix
+++ b/pkgs/development/python-modules/imapclient/default.nix
@@ -8,20 +8,27 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "imapclient";
-  version = "4.0.1";
+  version = "4.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mjs";
     repo = "imapclient";
     tag = finalAttrs.version;
-    hash = "sha256-FqQfHO1kVdX5AreQichJYCMzXRRLzVJRYm/t9RouAxw=";
+    hash = "sha256-ISlu27FRFHNvPaMyvtCY3izwYDx9Vd5BXTWjklZ5+ZE=";
   };
 
   build-system = [ setuptools ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
+  preCheck = ''
+    # NIX_SSL_CERT_FILE is set to an invalid path (/no-cert-file.crt)
+    # by default and overrides SSL_CERT_FILE when it's set. This
+    # results in the tests relying on modifying SSL_CERT_FILE failing.
+    unset NIX_SSL_CERT_FILE
+  '';
+
   pythonImportsCheck = [
     "imapclient"
     "imapclient.response_types"
