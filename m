From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.securestring: init at 0.2
Date: Mon, 11 Aug 2025 15:53:07 +0000
Message-ID: <432855.patch.99c4eddd4768@nixpkgs.nixlore.dev>
In-Reply-To: <432855@nixpkgs.nixlore.dev>
References: <432855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432855/commits/99c4eddd4768879e70545c556eafda2b44bd21fd
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 .../python-modules/securestring/default.nix   | 36 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/python-modules/securestring/default.nix

diff --git a/pkgs/development/python-modules/securestring/default.nix b/pkgs/development/python-modules/securestring/default.nix
new file mode 100644
index 000000000000..b0def76456dd
--- /dev/null
+++ b/pkgs/development/python-modules/securestring/default.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  openssl,
+}:
+
+buildPythonPackage rec {
+  pname = "securestring";
+  version = "0.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "dnet";
+    repo = "pysecstr";
+    tag = "v${version}";
+    hash = "sha256-FV5NUPberA5nqHad8IwkQLMldT1DPqTGpqOwgQ2zSdI=";
+  };
+
+  build-system = [ setuptools ];
+
+  buildInputs = [ openssl ];
+
+  pythonImportsCheck = [ "SecureString" ];
+
+  # no upstream tests exist
+  doCheck = false;
+
+  meta = {
+    description = "Clears the contents of strings containing cryptographic material";
+    homepage = "https://github.com/dnet/pysecstr";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.ethancedwards8 ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6f07217d973d..42b200062644 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -16293,6 +16293,8 @@ self: super: with self; {
 
   secure = callPackage ../development/python-modules/secure { };
 
+  securestring = callPackage ../development/python-modules/securestring { };
+
   securesystemslib = callPackage ../development/python-modules/securesystemslib { };
 
   securetar = callPackage ../development/python-modules/securetar { };
