From: "Mahyar Mirrashed" <mah.mirr@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onepassword-sdk: init at 0.4.1b1
Date: Fri, 20 Feb 2026 02:11:24 +0000
Message-ID: <492333.patch.2b2f3872caaf@nixpkgs.nixlore.dev>
In-Reply-To: <492333@nixpkgs.nixlore.dev>
References: <492333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492333/commits/2b2f3872caaf0502d5a3ed66d8061f471f726855
X-GitHub-Login: mahyarmirrashed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../onepassword-sdk/default.nix               | 45 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 47 insertions(+)
 create mode 100644 pkgs/development/python-modules/onepassword-sdk/default.nix

diff --git a/pkgs/development/python-modules/onepassword-sdk/default.nix b/pkgs/development/python-modules/onepassword-sdk/default.nix
new file mode 100644
index 000000000000..9b2538dd873d
--- /dev/null
+++ b/pkgs/development/python-modules/onepassword-sdk/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  pydantic,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "onepassword-sdk";
+  version = "0.4.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "1Password";
+    repo = "onepassword-sdk-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-mMmHC5zBY1w+Y+NAZJkP7m1CqErwCv2bMNAo1TTNm6E=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    pydantic
+  ];
+
+  # Tests require a live 1Password service account token.
+  doCheck = false;
+
+  pythonImportsCheck = [ "onepassword" ];
+
+  meta = {
+    description = "1Password Python SDK for programmatic secret management";
+    homepage = "https://github.com/1Password/onepassword-sdk-python";
+    changelog = "https://github.com/1Password/onepassword-sdk-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ mahyarmirrashed ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3f6286fd59ea..8c3beec0c1fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11272,6 +11272,8 @@ self: super: with self; {
 
   onedrive-personal-sdk = callPackage ../development/python-modules/onedrive-personal-sdk { };
 
+  onepassword-sdk = callPackage ../development/python-modules/onepassword-sdk { };
+
   onetimepad = callPackage ../development/python-modules/onetimepad { };
 
   onetimepass = callPackage ../development/python-modules/onetimepass { };
