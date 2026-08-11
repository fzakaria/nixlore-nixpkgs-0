From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.cryptomobile: init at 0-unstable-2025-08-30
Date: Tue, 11 Aug 2026 19:05:20 +0000
Message-ID: <551581.patch.f184fbb04e0c@nixpkgs.nixlore.dev>
In-Reply-To: <551581@nixpkgs.nixlore.dev>
References: <551581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551581/commits/f184fbb04e0c434ee2d248517ab8f281ff0e2a29
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/cryptomobile/default.nix   | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/cryptomobile/default.nix

diff --git a/pkgs/development/python-modules/cryptomobile/default.nix b/pkgs/development/python-modules/cryptomobile/default.nix
new file mode 100644
index 000000000000..576b88aa0aae
--- /dev/null
+++ b/pkgs/development/python-modules/cryptomobile/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  python,
+  unittestCheckHook,
+  cryptography,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cryptomobile";
+  version = "0-unstable-2025-08-30";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mitshell";
+    repo = "cryptomobile";
+    rev = "0857cbbf140c05c54688bdb2076c25eb8f3ddb89";
+    hash = "sha256-GxRf+0QBmWHBEYMuBeFX9S63Nbbq8jyXF+L2Uj8VCXk=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonImportsCheck = [ "CryptoMobile" ];
+
+  nativeCheckInputs = [
+    unittestCheckHook # for test/test_CryptoMobile.py
+    cryptography
+  ];
+
+  checkPhase = ''
+    runHook preCheck
+
+    ${python.interpreter} ./test/test_CM.py
+    ${python.interpreter} ./test/test_ECIES.py
+    ${python.interpreter} ./test/test_Milenage.py
+    ${python.interpreter} ./test/test_TUAK.py
+
+    runHook postCheck
+  '';
+
+  meta = {
+    description = "Cryptography for mobile network";
+    homepage = "https://github.com/mitshell/CryptoMobile";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ felbinger ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index befd954b2254..9c410ac2e421 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3779,6 +3779,8 @@ self: super: with self; {
 
   cryptolyzer = callPackage ../development/python-modules/cryptolyzer { };
 
+  cryptomobile = callPackage ../development/python-modules/cryptomobile { };
+
   cryptoparser = callPackage ../development/python-modules/cryptoparser { };
 
   crysp = callPackage ../development/python-modules/crysp { };
