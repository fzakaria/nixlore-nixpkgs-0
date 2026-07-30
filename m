From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.django-hierarkey: 2.0.1 -> 2.0.2
Date: Thu, 30 Jul 2026 21:39:02 +0000
Message-ID: <547559.patch.7f1c81fcef43@nixpkgs.nixlore.dev>
In-Reply-To: <547559@nixpkgs.nixlore.dev>
References: <547559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547559/commits/7f1c81fcef43b2f739ce369893e6622f879b9d3f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/django-hierarkey/default.nix          | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/django-hierarkey/default.nix b/pkgs/development/python-modules/django-hierarkey/default.nix
index f366fb3fa58c..0d034ecbcb6d 100644
--- a/pkgs/development/python-modules/django-hierarkey/default.nix
+++ b/pkgs/development/python-modules/django-hierarkey/default.nix
@@ -17,16 +17,21 @@
 
 buildPythonPackage rec {
   pname = "django-hierarkey";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "raphaelm";
     repo = "django-hierarkey";
     tag = version;
-    hash = "sha256-zIz7aokOGLGXV/xJnYcz8lBP7b2rxLrfaD3i/DLpFR8=";
+    hash = "sha256-ZsT696E1wBvElj99mMa6SuqVr7XD8NzJiMKGNOBOTrA=";
   };
 
+  postPatch = ''
+    substituteInPlace tests/settings.py \
+      --replace-fail "/var/tmp" "$TMPDIR"
+  '';
+
   build-system = [ setuptools ];
 
   dependencies = [ python-dateutil ];
