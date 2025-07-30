From: "sdubey-ks" <sdubey@keepersecurity.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.keepercommander: init at 17.1.3
Date: Wed, 30 Jul 2025 08:43:29 +0000
Message-ID: <429556.patch.31a6788861ed@nixpkgs.nixlore.dev>
In-Reply-To: <429556@nixpkgs.nixlore.dev>
References: <429556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429556/commits/31a6788861ede7888c7716226a40637fd958337f
X-GitHub-Login: sdubey-ks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../keepercommander/default.nix               | 86 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/keepercommander/default.nix

diff --git a/pkgs/development/python-modules/keepercommander/default.nix b/pkgs/development/python-modules/keepercommander/default.nix
new file mode 100644
index 000000000000..abde633ed7f3
--- /dev/null
+++ b/pkgs/development/python-modules/keepercommander/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  fetchFromGitHub,
+  setuptools,
+  setuptools-scm,
+  requests,
+  pycryptodomex,
+  colorama,
+  prompt-toolkit,
+  keyring,
+  pykeepass,
+  asciitree,
+  bcrypt,
+  fido2_2,
+  flask,
+  flask-limiter,
+  protobuf,
+  psutil,
+  pyngrok,
+  pyperclip,
+  pysocks,
+  python-dotenv,
+  tabulate,
+  websockets,
+  pydantic,
+  fpdf2,
+  keeper-secrets-manager-core,
+  aiortc,
+}:
+let
+  fido2 = fido2_2;
+in
+buildPythonPackage rec {
+  pname = "keepercommander";
+  version = "17.1.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Keeper-Security";
+    repo = "Commander";
+    rev = "21c5eabf05ca8031da97d3ab9b8bcdc8039c558c";
+    hash = "sha256-LxVv3n8RsxDM8a4EogN70zxphgVgiAb+xgx4ZZmveIw=";
+  };
+
+  build-system = [
+    setuptools
+    setuptools-scm
+  ];
+
+  dependencies = [
+    requests
+    pycryptodomex
+    colorama
+    prompt-toolkit
+    keyring
+    pykeepass
+    asciitree
+    bcrypt
+    fido2
+    flask
+    flask-limiter
+    protobuf
+    psutil
+    pyngrok
+    pyperclip
+    pysocks
+    python-dotenv
+    tabulate
+    websockets
+    pydantic
+    fpdf2
+    keeper-secrets-manager-core
+    aiortc
+  ];
+
+  pythonImportsCheck = [ "keepercommander" ];
+
+  meta = {
+    description = "Command-line interface and SDK for Keeper Password Manager";
+    homepage = "https://github.com/Keeper-Security/Commander";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ sdubey-ks ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fe989dc9c7f0..10f9f4cd847a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7679,6 +7679,8 @@ self: super: with self; {
     callPackage ../development/python-modules/keeper-secrets-manager-core
       { };
 
+  keepercommander = callPackage ../development/python-modules/keepercommander { };
+
   keepkey = callPackage ../development/python-modules/keepkey { };
 
   keepkey-agent = callPackage ../development/python-modules/keepkey-agent { };
