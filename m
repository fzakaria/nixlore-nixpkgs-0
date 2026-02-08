From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3.pkgs.pyrate-limiter_2: init at 2.10.0
Date: Sun, 08 Feb 2026 08:09:54 +0000
Message-ID: <488243.patch.4731e2e2734c@nixpkgs.nixlore.dev>
In-Reply-To: <488243@nixpkgs.nixlore.dev>
References: <488243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488243/commits/4731e2e2734cb64706bcdfe9b203220d54afc890
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pyrate-limiter_2/default.nix              | 34 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 36 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyrate-limiter_2/default.nix

diff --git a/pkgs/development/python-modules/pyrate-limiter_2/default.nix b/pkgs/development/python-modules/pyrate-limiter_2/default.nix
new file mode 100644
index 000000000000..ebfafeb6176f
--- /dev/null
+++ b/pkgs/development/python-modules/pyrate-limiter_2/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  poetry-core,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyrate-limiter";
+  # nixpkgs-update: no auto update
+  version = "2.10.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "vutran1710";
+    repo = "PyrateLimiter";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-CPusPeyTS+QyWiMHsU0ii9ZxPuizsqv0wQy3uicrDw0=";
+  };
+
+  build-system = [ poetry-core ];
+
+  pythonImportsCheck = [ "pyrate_limiter" ];
+
+  passthru.skipBulkUpdate = true;
+
+  meta = {
+    description = "Python Rate-Limiter using Leaky-Bucket Algorimth Family";
+    homepage = "https://github.com/vutran1710/PyrateLimiter";
+    changelog = "https://github.com/vutran1710/PyrateLimiter/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 5ec00f4bb2a6..a8274ac1acf0 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14513,6 +14513,8 @@ self: super: with self; {
 
   pyrate-limiter = callPackage ../development/python-modules/pyrate-limiter { };
 
+  pyrate-limiter_2 = callPackage ../development/python-modules/pyrate-limiter_2 { };
+
   pyrdfa3 = callPackage ../development/python-modules/pyrdfa3 { };
 
   pyre-extensions = callPackage ../development/python-modules/pyre-extensions { };
