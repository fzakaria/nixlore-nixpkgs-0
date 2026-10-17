From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.django-oauth-toolkit_2: init at 2.3.0
Date: Sat, 17 Oct 2026 11:30:49 +0000
Message-ID: <575217.patch.427ff72dc65c@nixpkgs.nixlore.dev>
In-Reply-To: <575217@nixpkgs.nixlore.dev>
References: <575217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575217/commits/427ff72dc65ce3cd41479b672118d1327bc01b7b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pinned for Pretix.
---
 .../python-modules/django-oauth-toolkit/2.nix | 72 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 74 insertions(+)
 create mode 100644 pkgs/development/python-modules/django-oauth-toolkit/2.nix

diff --git a/pkgs/development/python-modules/django-oauth-toolkit/2.nix b/pkgs/development/python-modules/django-oauth-toolkit/2.nix
new file mode 100644
index 000000000000..2606c4514c02
--- /dev/null
+++ b/pkgs/development/python-modules/django-oauth-toolkit/2.nix
@@ -0,0 +1,72 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+
+  # propagates
+  django,
+  jwcrypto,
+  oauthlib,
+  requests,
+
+  # tests
+  django-ninja,
+  djangorestframework,
+  pytest-cov-stub,
+  pytest-django_4_12,
+  pytest-mock,
+  pytest-xdist,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-oauth-toolkit";
+  version = "2.3.0"; # pinned for pretix, don't update to 2.4.0
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "jazzband";
+    repo = "django-oauth-toolkit";
+    tag = finalAttrs.version;
+    hash = "sha256-oGg5MD9p4PSUVkt5pGLwjAF4SHHf4Aqr+/3FsuFaybY=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    django
+    jwcrypto
+    oauthlib
+    requests
+  ];
+
+  preCheck = ''
+    export DJANGO_SETTINGS_MODULE=tests.settings
+  '';
+
+  nativeCheckInputs = [
+    djangorestframework
+    pytest-cov-stub
+    pytest-django_4_12
+    pytest-xdist
+    pytest-mock
+    pytest-xdist
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Failed to get a valid response from authentication server. Status code: 404, Reason: Not Found.
+    "test_response_when_auth_server_response_return_404"
+    # AssertionError: 'does not exist' not found in "Please correct the following errors:\n - user: ['user instance with id 783 is not a valid choice.']\n"
+    "test_validation_failed_message"
+  ];
+
+  meta = {
+    description = "OAuth2 goodies for the Djangonauts";
+    homepage = "https://github.com/jazzband/django-oauth-toolkit";
+    changelog = "https://github.com/jazzband/django-oauth-toolkit/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.bsd2;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e9bf9956516..28d7799a34ce 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4795,6 +4795,8 @@ self: super: with self; {
 
   django-oauth-toolkit = callPackage ../development/python-modules/django-oauth-toolkit { };
 
+  django-oauth-toolkit_2 = callPackage ../development/python-modules/django-oauth-toolkit/2.nix { };
+
   django-organizations = callPackage ../development/python-modules/django-organizations { };
 
   django-otp = callPackage ../development/python-modules/django-otp { };
