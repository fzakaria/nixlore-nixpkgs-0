From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] python3Packages.pycoingecko: init at 3.2.0
Date: Thu, 09 Jul 2026 18:39:01 +0000
Message-ID: <540082.patch.3c3bf412b2e6@nixpkgs.nixlore.dev>
In-Reply-To: <540082@nixpkgs.nixlore.dev>
References: <540082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540082/commits/3c3bf412b2e6881c7c436219a53c75d60933cb9a
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pycoingecko/default.nix    | 28 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/development/python-modules/pycoingecko/default.nix

diff --git a/pkgs/development/python-modules/pycoingecko/default.nix b/pkgs/development/python-modules/pycoingecko/default.nix
new file mode 100644
index 000000000000..d12f97695de6
--- /dev/null
+++ b/pkgs/development/python-modules/pycoingecko/default.nix
@@ -0,0 +1,28 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  setuptools,
+  requests,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pycoingecko";
+  version = "3.2.0";
+  src = fetchFromGitHub {
+    owner = "man-c";
+    repo = "pycoingecko";
+    tag = finalAttrs.version;
+    hash = "sha256-ltqOp33t3jgofqT8NkDV/dy6qbn9e5vxkdLNn2ERpq8=";
+  };
+  pyproject = true;
+  build-system = [ setuptools ];
+  dependencies = [ requests ];
+  meta = {
+    description = "Python wrapper around the CoinGecko API";
+    homepage = "https://github.com/man-c/pycoingecko";
+    changelog = "https://github.com/man-c/pycoingecko/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ n0099 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2717c28658c8..d150ec7812fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14958,6 +14958,8 @@ self: super: with self; {
 
   pycoin = callPackage ../development/python-modules/pycoin { };
 
+  pycoingecko = callPackage ../development/python-modules/pycoingecko { };
+
   pycollada = callPackage ../development/python-modules/pycollada { };
 
   pycolorecho = callPackage ../development/python-modules/pycolorecho { };
