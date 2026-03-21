From: =?utf-8?q?Marijan_Petri=C4=8Devi=C4=87?= <marijan.petricevic94@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.slixmpp-omemo: init at 2.1.0
Date: Sat, 21 Mar 2026 09:36:07 +0000
Message-ID: <501897.patch.8237393b9276@nixpkgs.nixlore.dev>
In-Reply-To: <501897@nixpkgs.nixlore.dev>
References: <501897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501897/commits/8237393b927646a81017c96a33fa5c36b45e1592
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/slixmpp-omemo/default.nix  | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/slixmpp-omemo/default.nix

diff --git a/pkgs/development/python-modules/slixmpp-omemo/default.nix b/pkgs/development/python-modules/slixmpp-omemo/default.nix
new file mode 100644
index 000000000000..b5cd50447020
--- /dev/null
+++ b/pkgs/development/python-modules/slixmpp-omemo/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  slixmpp,
+  omemo,
+  oldmemo,
+  twomemo,
+  typing-extensions,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "slixmpp-omemo";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Syndace";
+    repo = "slixmpp-omemo";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UL7rIzuG33yIB+mvgcgC19cBrNobLi15bRaJjWrDNF4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    slixmpp
+    omemo
+    oldmemo
+    twomemo
+    typing-extensions
+  ]
+  ++ oldmemo.optional-dependencies.xml;
+
+  doCheck = true;
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+  ];
+
+  meta = {
+    changelog = "https://github.com/Syndace/slixmpp-omemo/releases/tag/v${finalAttrs.version}/CHANGELOG.md";
+    description = "Slixmpp plugin for the Multi-End Message and Object Encryption protocol";
+    homepage = "https://github.com/Syndace/slixmpp-omemo";
+    license = lib.licenses.agpl3Only;
+    maintainers = with lib.maintainers; [ marijanp ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d63ceadbc1cb..598a435100ca 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17800,6 +17800,8 @@ self: super: with self; {
 
   slixmpp = callPackage ../development/python-modules/slixmpp { inherit (pkgs) gnupg; };
 
+  slixmpp-omemo = callPackage ../development/python-modules/slixmpp-omemo { };
+
   slob = callPackage ../development/python-modules/slob { };
 
   slovnet = callPackage ../development/python-modules/slovnet { };
