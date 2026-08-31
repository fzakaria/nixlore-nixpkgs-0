From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.django-bootstrap4: 26.1 -> 26.2
Date: Mon, 31 Aug 2026 19:57:42 +0000
Message-ID: <558520.patch.b7321b50a23d@nixpkgs.nixlore.dev>
In-Reply-To: <558520@nixpkgs.nixlore.dev>
References: <558520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558520/commits/b7321b50a23d99eae85a5d3a64b33c9b5f462cfc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zostera/django-bootstrap4/blob/v26.2/CHANGELOG.md
---
 .../python-modules/django-bootstrap4/default.nix            | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/django-bootstrap4/default.nix b/pkgs/development/python-modules/django-bootstrap4/default.nix
index 727e11b5076b..a000b51e2632 100644
--- a/pkgs/development/python-modules/django-bootstrap4/default.nix
+++ b/pkgs/development/python-modules/django-bootstrap4/default.nix
@@ -19,19 +19,19 @@
 
 buildPythonPackage rec {
   pname = "django-bootstrap4";
-  version = "26.1";
+  version = "26.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zostera";
     repo = "django-bootstrap4";
     tag = "v${version}";
-    hash = "sha256-g66JJVPB+YQjN5IHSu/jqKVu5gS8Llb+mALJ9f5H2ds=";
+    hash = "sha256-7MmooIDiZFlrOm/vwIU57wEzdIyw6dEDkgFCYydOFxo=";
   };
 
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace-fail "uv_build>=0.9.6,<0.10.0" uv_build
+      --replace-fail "uv_build>=0.9.6,<0.13.0" uv_build
   '';
 
   build-system = [ uv-build ];
