From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] glitchtip.django-allauth-async: init at 65.16.1.7
Date: Fri, 14 Aug 2026 00:48:56 +0000
Message-ID: <552485.patch.5ed7a0d4d83c@nixpkgs.nixlore.dev>
In-Reply-To: <552485@nixpkgs.nixlore.dev>
References: <552485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552485/commits/5ed7a0d4d83ccab5866ac2315b89172569abca1b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gl/glitchtip/django-allauth-async.nix     | 125 ++++++++++++++++++
 pkgs/by-name/gl/glitchtip/package.nix         |   3 +-
 2 files changed, 127 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/by-name/gl/glitchtip/django-allauth-async.nix

diff --git a/pkgs/by-name/gl/glitchtip/django-allauth-async.nix b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
new file mode 100644
index 000000000000..41156cc792d1
--- /dev/null
+++ b/pkgs/by-name/gl/glitchtip/django-allauth-async.nix
@@ -0,0 +1,125 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitLab,
+  python,
+
+  # build-system
+  setuptools,
+  setuptools-scm,
+
+  # build-time dependencies
+  gettext,
+
+  # dependencies
+  aiohttp,
+  asgiref,
+  django,
+
+  # optional-dependencies
+  fido2,
+  oauthlib,
+  python3-openid,
+  python3-saml,
+  requests,
+  requests-oauthlib,
+  pyjwt,
+  qrcode,
+
+  # tests
+  django-ninja,
+  djangorestframework,
+  pillow,
+  psycopg2,
+  pytest-asyncio,
+  pytest-django,
+  pytestCheckHook,
+  pyyaml,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "django-allauth-async";
+  version = "65.16.1.7";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitLab {
+    owner = "glitchtip";
+    repo = "django-allauth-async";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0eUqIbQT4+8qH3oiGrXUzXBzy9iE5vhn00xdUBCGDh0=";
+  };
+
+  nativeBuildInputs = [ gettext ];
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    aiohttp
+    asgiref
+    django
+  ];
+
+  preBuild = ''
+    ${python.pythonOnBuildForHost.interpreter} -m django compilemessages
+  '';
+
+  optional-dependencies = {
+    headless = [
+      pyjwt
+    ]
+    ++ pyjwt.optional-dependencies.crypto;
+    headless-spec = [ pyyaml ];
+    idp-oidc = [
+      oauthlib
+      pyjwt
+    ]
+    ++ pyjwt.optional-dependencies.crypto;
+    mfa = [
+      fido2
+      qrcode
+    ];
+    openid = [ python3-openid ];
+    saml = [ python3-saml ];
+    socialaccount = [
+      requests
+      requests-oauthlib
+      pyjwt
+    ]
+    ++ pyjwt.optional-dependencies.crypto;
+    steam = [ python3-openid ];
+  };
+
+  pythonImportsCheck = [ "allauth_async" ];
+
+  nativeCheckInputs = [
+    django-ninja
+    djangorestframework
+    pillow
+    psycopg2
+    pytest-asyncio
+    pytest-django
+    pytestCheckHook
+    pyyaml
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  disabledTests = [
+    # Tests require network access
+    "test_login"
+  ];
+
+  meta = {
+    description = "Native-asyncio twin of allauth's authentication flows for ASGI applications";
+    downloadPage = "https://gitlab.com/glitchtip/django-allauth-async/";
+    homepage = "https://allauth.org";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      defelo
+      felbinger
+    ];
+  };
+})
diff --git a/pkgs/by-name/gl/glitchtip/package.nix b/pkgs/by-name/gl/glitchtip/package.nix
index a623377e0b95..4fb6a9d894cd 100644
--- a/pkgs/by-name/gl/glitchtip/package.nix
+++ b/pkgs/by-name/gl/glitchtip/package.nix
@@ -13,6 +13,7 @@ let
     self = python;
     packageOverrides = final: prev: {
       django = final.django_6;
+      django-allauth-async = final.callPackage ./django-allauth-async.nix { };
       glitchtip-rust = final.callPackage ./glitchtip-rust.nix { };
     };
   };
@@ -130,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     inherit frontend python;
-    inherit (python.pkgs) glitchtip-rust;
+    inherit (python.pkgs) django-allauth-async glitchtip-rust;
     tests = { inherit (nixosTests) glitchtip; };
     updateScript = ./update.sh;
   };
