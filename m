From: "grindhold" <grindhold@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.django-embed-video: init at 1.4.10
Date: Wed, 14 Oct 2026 16:36:32 +0000
Message-ID: <574056.patch.976fec910a71@nixpkgs.nixlore.dev>
In-Reply-To: <574056@nixpkgs.nixlore.dev>
References: <574056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574056/commits/976fec910a716aa6ff4c8c91efa89ccb8d635ea0
X-GitHub-Login: grindhold
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../django-embed-video/default.nix            | 51 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 53 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-embed-video/default.nix

diff --git a/pkgs/development/python-modules/django-embed-video/default.nix b/pkgs/development/python-modules/django-embed-video/default.nix
new file mode 100644
index 000000000000..772822d6d90f
--- /dev/null
+++ b/pkgs/development/python-modules/django-embed-video/default.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  setuptools,
+  setuptools-scm,
+  readme,
+  django,
+  requests,
+
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-embed-video";
+  version = "1.4.11";
+  __structuredAttrs = true;
+
+  pyproject = true;
+
+  build-system = [
+    setuptools
+    setuptools-scm
+    readme
+  ];
+
+  dependencies = [
+    django
+    requests
+  ];
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-embed-video";
+    tag = finalAttrs.version;
+    hash = "sha256-aftT558x/ffbfotzPfmG2ByDBlvV4m36XD7WMzRIBXw=";
+  };
+
+  pythonImportsCheck = [ "embed_video" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Django app for easy embedding YouTube and Vimeo videos and music from SoundCloud";
+    homepage = "https://github.com/jazzband/django-embed-video";
+    changelog = "https://github.com/jazzband/django-embed-video/blog/${finalAttrs.src.rev}/CHANGES.rst";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ grindhold ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6b6ce40ab38a..8eb770f97dca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4667,6 +4667,8 @@ self: super: with self; {
 
   django-elasticsearch-dsl = callPackage ../development/python-modules/django-elasticsearch-dsl { };
 
+  django-embed-video = callPackage ../development/python-modules/django-embed-video { };
+
   django-encrypted-model-fields =
     callPackage ../development/python-modules/django-encrypted-model-fields
       { };
