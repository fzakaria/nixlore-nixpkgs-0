From: "Tristan Ross" <tristan.ross@determinate.systems>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pythonPackages.django-extra-views: init 0.7.1
Date: Wed, 11 Mar 2026 22:24:06 +0000
Message-ID: <499057.patch.48d338dcd09e@nixpkgs.nixlore.dev>
In-Reply-To: <499057@nixpkgs.nixlore.dev>
References: <499057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499057/commits/48d338dcd09e5535e6d1c4e09e6f3565a6e928ff
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-extra-views/default.nix            | 26 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-extra-views/default.nix

diff --git a/pkgs/development/python-modules/django-extra-views/default.nix b/pkgs/development/python-modules/django-extra-views/default.nix
new file mode 100644
index 000000000000..dcdbe3f0c929
--- /dev/null
+++ b/pkgs/development/python-modules/django-extra-views/default.nix
@@ -0,0 +1,26 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "django-extra-views";
+  version = "0.7.1";
+  format = "setuptools";
+
+  src = fetchFromGitHub {
+    owner = "AndrewIngram";
+    repo = "django-extra-views";
+    tag = finalAttrs.version;
+    hash = "sha256-MvZpnpusg3DVayunMxr/DwFCQvsOd5+QkI/SPdCl99c=";
+  };
+
+  meta = {
+    description = "Django package which introduces additional class-based views in order to simplify common design patterns such as those found in the Django admin interface";
+    homepage = "https://github.com/AndrewIngram/django-extra-views";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ RossComputerGuy ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dd5588afff96..481b07545726 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4174,6 +4174,8 @@ self: super: with self; {
 
   django-extensions = callPackage ../development/python-modules/django-extensions { };
 
+  django-extra-views = callPackage ../development/python-modules/django-extra-views { };
+
   django-filer = callPackage ../development/python-modules/django-filer { };
 
   django-filingcabinet = callPackage ../development/python-modules/django-filingcabinet { };
