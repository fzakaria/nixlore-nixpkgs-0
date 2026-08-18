From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] powerview: 2025.1.1 -> 2026.2.1
Date: Tue, 18 Aug 2026 19:12:52 +0000
Message-ID: <554025.patch.b447436b3f69@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/b447436b3f69aadbf8537ad5ea7e7e7cf6c4b911
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/powerview/package.nix | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/po/powerview/package.nix b/pkgs/by-name/po/powerview/package.nix
index 5c8ba2ba6bdb..22d1cb633b40 100644
--- a/pkgs/by-name/po/powerview/package.nix
+++ b/pkgs/by-name/po/powerview/package.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication (finalAttrs: {
   pname = "powerview";
-  version = "2025.1.1";
+  version = "2026.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aniqfakhrul";
     repo = "powerview.py";
-    tag = finalAttrs.version;
-    hash = "sha256-kA7vb3YwUlolEnSJRFi+YZoq4yZsdMG+Snk7zsyOCmQ=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sJAmdkcAfkwg6DsH0pLjIrvYDPbiPeQgMj81ZhPseDA=";
   };
 
   pythonRemoveDeps = [
@@ -22,17 +22,20 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     "flask-basicauth"
   ];
 
+  pythonRelaxDeps = [ "chardet" ];
+
   build-system = with python3.pkgs; [ setuptools ];
 
   dependencies = with python3.pkgs; [
     chardet
     dnspython
     dsinternals
+    fastmcp
     flask
     gnureadline
+    gssapi
     impacket
     ldap3-bleeding-edge
-    mcp
     pycryptodome
     python-dateutil
     requests-ntlm
