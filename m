From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.django-querytagger: init at 0.0.3
Date: Thu, 30 Jul 2026 21:39:03 +0000
Message-ID: <547559.patch.60a40a914a61@nixpkgs.nixlore.dev>
In-Reply-To: <547559@nixpkgs.nixlore.dev>
References: <547559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547559/commits/60a40a914a619bca39339416eaae61bd3afe68e7
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New dependency for Pretix 2026.7.0.
---
 .../django-querytagger/default.nix            | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-querytagger/default.nix

diff --git a/pkgs/development/python-modules/django-querytagger/default.nix b/pkgs/development/python-modules/django-querytagger/default.nix
new file mode 100644
index 000000000000..c0686faf3a1d
--- /dev/null
+++ b/pkgs/development/python-modules/django-querytagger/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-querytagger";
+  version = "0.0.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pretix";
+    repo = "django-querytagger";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-MtoxJ8Ci8UxHy2UBNMD7Z4fSWYnNpCZNxeYoAqkqSNA=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  pythonImportsCheck = [
+    "django_querytagger"
+  ];
+
+  doCheck = false; # no tests
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Correlate SQL query logs in your database with your Django application and logs";
+    homepage = "https://github.com/pretix/django-querytagger";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bd83296adaea..ecbd264d917e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4731,6 +4731,8 @@ self: super: with self; {
 
   django-q2 = callPackage ../development/python-modules/django-q2 { };
 
+  django-querytagger = callPackage ../development/python-modules/django-querytagger { };
+
   django-ranged-response = callPackage ../development/python-modules/django-ranged-response { };
 
   django-raster = callPackage ../development/python-modules/django-raster { };
