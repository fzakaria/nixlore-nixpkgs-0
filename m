From: "euxane" <euxane.trangirard@euxane.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] otterwiki: 2.17.3 -> 2.20.5
Date: Fri, 05 Sep 2025 20:17:32 +0000
Message-ID: <440513.patch.27f98b89408f@nixpkgs.nixlore.dev>
In-Reply-To: <440513@nixpkgs.nixlore.dev>
References: <440513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440513/commits/27f98b89408fb8802b61904947d88c679f7a92da
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ot/otterwiki/package.nix | 18 ++++--------------
 1 file changed, 4 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ot/otterwiki/package.nix b/pkgs/by-name/ot/otterwiki/package.nix
index 58d4d563daf0..73e51a446aa7 100644
--- a/pkgs/by-name/ot/otterwiki/package.nix
+++ b/pkgs/by-name/ot/otterwiki/package.nix
@@ -4,7 +4,6 @@
   nix-update-script,
   nixosTests,
   python3,
-  fetchPypi,
 }:
 
 let
@@ -13,14 +12,14 @@ let
 in
 python.pkgs.buildPythonApplication rec {
   pname = "otterwiki";
-  version = "2.17.3";
+  version = "2.20.5";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "redimp";
     repo = "otterwiki";
     tag = "v${version}";
-    hash = "sha256-qvSA2SrU2TD2tEb4LS1d2piKC6k3QSBNvR0a7tLGMYA=";
+    hash = "sha256-Yov80c5LjofVMh45uz4gVUF7nTiy/tNB9wEyVM/ppro=";
   };
 
   build-system = with python.pkgs; [ setuptools ];
@@ -30,23 +29,14 @@ python.pkgs.buildPythonApplication rec {
     werkzeug
     flask-login
     flask-mail
+    flask-wtf
     sqlalchemy
     flask-sqlalchemy
     flask
     jinja2
     gitpython
     cython
-
-    # app depends on a version of mistune older than the one in nixpkgs
-    (mistune.overridePythonAttrs (oldAttrs: rec {
-      version = "2.0.5";
-      src = fetchPypi {
-        inherit (oldAttrs) pname;
-        inherit version;
-        hash = "sha256-AkYRPLJJLbh1xr5Wl0p8iTMzvybNkokchfYxUc7gnTQ=";
-      };
-    }))
-
+    mistune
     pygments
     pillow
     pyyaml
