From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] django-jsonform: init at 2.23.2
Date: Sun, 03 May 2026 12:30:06 +0000
Message-ID: <516091.patch.45d567308c19@nixpkgs.nixlore.dev>
In-Reply-To: <516091@nixpkgs.nixlore.dev>
References: <516091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516091/commits/45d567308c19d61f67b2f22aefd346efdad7bf70
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[django-jsonform](https://github.com/bhch/django-jsonform) is a JSON editing form field for Django.

Assisted-by: Claude:claude-opus-4-7

Signed-off-by: cinereal <cinereal@riseup.net>
---
 .../django-jsonform/default.nix               | 33 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-jsonform/default.nix

diff --git a/pkgs/development/python-modules/django-jsonform/default.nix b/pkgs/development/python-modules/django-jsonform/default.nix
new file mode 100644
index 000000000000..3e6c5c6399fa
--- /dev/null
+++ b/pkgs/development/python-modules/django-jsonform/default.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  django,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-jsonform";
+  version = "2.23.2";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "bhch";
+    repo = "django-jsonform";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OyVaaMldvAPqyML7eWMk8FtML5ssPtaDWGlqqx9fSkM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ django ];
+
+  pythonImportsCheck = [ "django_jsonform" ];
+
+  meta = {
+    description = "Better, user-friendly JSON editing form field for Django admin";
+    homepage = "https://github.com/bhch/django-jsonform";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ kiara ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 697424104240..a277aad7346a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4232,6 +4232,8 @@ self: super: with self; {
 
   django-json-widget = callPackage ../development/python-modules/django-json-widget { };
 
+  django-jsonform = callPackage ../development/python-modules/django-jsonform { };
+
   django-lasuite = callPackage ../development/python-modules/django-lasuite { };
 
   django-leaflet = callPackage ../development/python-modules/django-leaflet { };
