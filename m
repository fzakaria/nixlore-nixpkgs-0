From: "Jon Seager" <jon@sgrs.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.macaroonbakery: remove package
Date: Thu, 18 Sep 2025 10:31:11 +0000
Message-ID: <443998.patch.d9f51e1466af@nixpkgs.nixlore.dev>
In-Reply-To: <443998@nixpkgs.nixlore.dev>
References: <443998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443998/commits/d9f51e1466afe6007cbf6705197b326e74fcd401
X-GitHub-Login: jnsgruk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/macaroonbakery/default.nix | 72 -------------------
 pkgs/top-level/python-packages.nix            |  2 -
 2 files changed, 74 deletions(-)
 delete mode 100644 pkgs/development/python-modules/macaroonbakery/default.nix

diff --git a/pkgs/development/python-modules/macaroonbakery/default.nix b/pkgs/development/python-modules/macaroonbakery/default.nix
deleted file mode 100644
index 085711ce1794..000000000000
--- a/pkgs/development/python-modules/macaroonbakery/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  nix-update-script,
-  protobuf,
-  pymacaroons,
-  pynacl,
-  pyrfc3339,
-  requests,
-  setuptools,
-  httmock,
-  fixtures,
-  pytestCheckHook,
-  mock,
-}:
-
-buildPythonPackage rec {
-  pname = "macaroonbakery";
-  version = "1.3.4";
-
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "go-macaroon-bakery";
-    repo = "py-macaroon-bakery";
-    tag = version;
-    hash = "sha256-NEhr8zkrHceeLbAyuUvc7U6dyQxkpkj0m5LlnBMafA0=";
-  };
-
-  # fix version string
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "VERSION = (1, 3, 3)" "VERSION = (1, 3, 4)"
-  '';
-
-  build-system = [ setuptools ];
-
-  dependencies = [
-    protobuf
-    pymacaroons
-    pynacl
-    pyrfc3339
-    requests
-  ];
-
-  pythonRelaxDeps = true;
-
-  pythonImportsCheck = [ "macaroonbakery" ];
-
-  nativeCheckInputs = [
-    fixtures
-    httmock
-    mock
-    pytestCheckHook
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Python library for working with macaroons";
-    homepage = "https://github.com/go-macaroon-bakery/py-macaroon-bakery";
-    changelog = "https://github.com/go-macaroon-bakery/py-macaroon-bakery/releases/tag/${version}";
-    license = lib.licenses.lgpl3Only;
-    maintainers = with lib.maintainers; [
-      adhityaravi
-      bepri
-      dstathis
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index cc8fac1e4cc6..adcbf4e197bf 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8860,8 +8860,6 @@ self: super: with self; {
 
   macaddress = callPackage ../development/python-modules/macaddress { };
 
-  macaroonbakery = callPackage ../development/python-modules/macaroonbakery { };
-
   macfsevents = callPackage ../development/python-modules/macfsevents { };
 
   macholib = callPackage ../development/python-modules/macholib { };
