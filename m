From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python313Packages.qtile-extras: 0.34.0 -> 0.34.1
Date: Sun, 14 Dec 2025 19:21:30 +0000
Message-ID: <470821.patch.974b5bb22b9e@nixpkgs.nixlore.dev>
In-Reply-To: <470821@nixpkgs.nixlore.dev>
References: <470821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470821/commits/974b5bb22b9e555216a751a863d828579b518ab9
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/qtile-extras/default.nix        | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qtile-extras/default.nix b/pkgs/development/python-modules/qtile-extras/default.nix
index 1739244c8dd9..41a38ed2e466 100644
--- a/pkgs/development/python-modules/qtile-extras/default.nix
+++ b/pkgs/development/python-modules/qtile-extras/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchpatch,
   anyio,
   gobject-introspection,
   gtk3,
@@ -23,16 +24,25 @@
 }:
 buildPythonPackage rec {
   pname = "qtile-extras";
-  version = "0.34.0";
+  version = "0.34.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "elParaguayo";
     repo = "qtile-extras";
     tag = "v${version}";
-    hash = "sha256-hDbNp9izcv8oaLkBbyjsY7vWZpC3vbuMlXi14cMOC3M=";
+    hash = "sha256-CtmTZmUQlqkDPd++n3fPbRB4z1NA4ZxnmIR84IjsURw=";
   };
 
+  patches = [
+    # Remove unpack of widget.eval call in tests
+    # https://github.com/elParaguayo/qtile-extras/pull/460
+    (fetchpatch {
+      url = "https://github.com/elParaguayo/qtile-extras/commit/359964520a9dcd2c7e12680bfc53e359d74c489b.patch?full_index=1";
+      hash = "sha256-nKt39bTaBbvEC5jWU6XH0pigTs4hpSmMIwFe/A9YdJA=";
+    })
+  ];
+
   build-system = [ setuptools-scm ];
 
   dependencies = [ gtk3 ];
