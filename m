From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.splinter: fix build with lxml 6
Date: Sat, 29 Nov 2025 21:39:41 +0000
Message-ID: <466391.patch.3c2193b39386@nixpkgs.nixlore.dev>
In-Reply-To: <466391@nixpkgs.nixlore.dev>
References: <466391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466391/commits/3c2193b393867868eff86dbfea7a293b6eefd8c4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lxml 6 doesn't find a `<body>` tag via the XPath expression `//body`
anymore when the parsed HTML doesn't contain any tags at all. This
causes some of splinter's tests to fail when lxml 6 is used.

(cherry picked from commit b055793dde56e314c0400607b1414b78a3e5facf)
---
 .../python-modules/splinter/default.nix       |  4 ++
 .../python-modules/splinter/lxml-6.patch      | 42 +++++++++++++++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/splinter/lxml-6.patch

diff --git a/pkgs/development/python-modules/splinter/default.nix b/pkgs/development/python-modules/splinter/default.nix
index b63e1876e002..a181b0349bbe 100644
--- a/pkgs/development/python-modules/splinter/default.nix
+++ b/pkgs/development/python-modules/splinter/default.nix
@@ -29,6 +29,10 @@ buildPythonPackage rec {
     hash = "sha256-PGGql8yI1YosoUBAyDoI/8k7s4sVYnXEV7eow3GHH88=";
   };
 
+  patches = [
+    ./lxml-6.patch
+  ];
+
   nativeBuildInputs = [ setuptools ];
 
   propagatedBuildInputs = [ urllib3 ];
diff --git a/pkgs/development/python-modules/splinter/lxml-6.patch b/pkgs/development/python-modules/splinter/lxml-6.patch
new file mode 100644
index 000000000000..1be98665cd11
--- /dev/null
+++ b/pkgs/development/python-modules/splinter/lxml-6.patch
@@ -0,0 +1,42 @@
+diff --git a/tests/fake_django/urls.py b/tests/fake_django/urls.py
+index 2ab75ff..bd736ab 100644
+--- a/tests/fake_django/urls.py
++++ b/tests/fake_django/urls.py
+@@ -52,7 +52,8 @@ def post_form(request):
+ 
+ 
+ def request_headers(request):
+-    body = "\n".join(f"{key}: {value}" for key, value in request.META.items())
++    headers = "\n".join(f"{key}: {value}" for key, value in request.META.items())
++    body = f"<html><body>{headers}</body></html>"
+     return HttpResponse(body)
+ 
+ 
+@@ -67,7 +68,7 @@ def upload_file(request):
+ 
+ 
+ def foo(request):
+-    return HttpResponse("BAR!")
++    return HttpResponse("<html><body>BAR!</body></html>")
+ 
+ 
+ def query_string(request):
+diff --git a/tests/fake_webapp.py b/tests/fake_webapp.py
+index ccd5bab..efc31c5 100644
+--- a/tests/fake_webapp.py
++++ b/tests/fake_webapp.py
+@@ -119,12 +119,12 @@ def upload_file():
+ 
+ @app.route("/headers", methods=["GET"])
+ def request_headers():
+-    return str(request.headers)
++    return f"<html><body>{request.headers}</body></html>"
+ 
+ 
+ @app.route("/foo")
+ def foo():
+-    return "BAR!"
++    return "<html><body>BAR!</body></html>"
+ 
+ 
+ @app.route("/query", methods=["GET"])
