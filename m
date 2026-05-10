From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.kiosker-python-api: init at 1.2.9
Date: Sun, 10 May 2026 05:11:42 +0000
Message-ID: <518582.patch.7ea190c8ecd1@nixpkgs.nixlore.dev>
In-Reply-To: <518582@nixpkgs.nixlore.dev>
References: <518582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518582/commits/7ea190c8ecd1b6c686569e0a992dcbffeeeeec04
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kiosker-python-api/default.nix            | 37 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/development/python-modules/kiosker-python-api/default.nix

diff --git a/pkgs/development/python-modules/kiosker-python-api/default.nix b/pkgs/development/python-modules/kiosker-python-api/default.nix
new file mode 100644
index 000000000000..839edb3b9d2c
--- /dev/null
+++ b/pkgs/development/python-modules/kiosker-python-api/default.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  httpx,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kiosker-python-api";
+  version = "1.2.9";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Top-North";
+    repo = "kiosker-python";
+    tag = finalAttrs.version;
+    hash = "sha256-DGJ1lxi4pP4gyRWDpeUdyPGCKQmzpRaWw8bwHrFUKF0=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ httpx ];
+
+  # Tests require a live Kiosker device (HOST/TOKEN env vars).
+  doCheck = false;
+
+  pythonImportsCheck = [ "kiosker" ];
+
+  meta = {
+    description = "Python wrapper for the Kiosker API";
+    homepage = "https://github.com/Top-North/kiosker-python";
+    changelog = "https://github.com/Top-North/kiosker-python/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6764c6b7795e..3e1f98459036 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8369,6 +8369,8 @@ self: super: with self; {
 
   kinparse = callPackage ../development/python-modules/kinparse { };
 
+  kiosker-python-api = callPackage ../development/python-modules/kiosker-python-api { };
+
   kiss-headers = callPackage ../development/python-modules/kiss-headers { };
 
   kitchen = callPackage ../development/python-modules/kitchen { };
