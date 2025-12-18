From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aiosendspin: init at 1.1.4
Date: Thu, 18 Dec 2025 14:41:24 +0000
Message-ID: <472048.patch.9dc92f5bef3c@nixpkgs.nixlore.dev>
In-Reply-To: <472048@nixpkgs.nixlore.dev>
References: <472048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472048/commits/9dc92f5bef3c502608cf83c51fc59935d886f9cd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New dependency for music-assistant 2.7.0.
---
 .../python-modules/aiosendspin/default.nix    | 59 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 61 insertions(+)
 create mode 100644 pkgs/development/python-modules/aiosendspin/default.nix

diff --git a/pkgs/development/python-modules/aiosendspin/default.nix b/pkgs/development/python-modules/aiosendspin/default.nix
new file mode 100644
index 000000000000..f04d7b212dfe
--- /dev/null
+++ b/pkgs/development/python-modules/aiosendspin/default.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  aiohttp,
+  av,
+  mashumaro,
+  orjson,
+  pillow,
+  zeroconf,
+
+  # meta
+  music-assistant,
+}:
+
+buildPythonPackage rec {
+  pname = "aiosendspin";
+  version = "1.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Sendspin";
+    repo = "aiosendspin";
+    tag = version;
+    hash = "sha256-/Li8EOH814D/1TiVVNy2khCYJVoLD1mL7pYIuZ7UX6Q=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    aiohttp
+    av
+    mashumaro
+    orjson
+    pillow
+    zeroconf
+  ];
+
+  doCheck = false; # no tests
+
+  pythonImportsCheck = [
+    "aiosendspin"
+  ];
+
+  meta = {
+    changelog = "https://github.com/Sendspin/aiosendspin/releases/tag/${src.tag}";
+    description = "Async Python library implementing the Sendspin Protocol";
+    homepage = "https://github.com/Sendspin/aiosendspin";
+    license = lib.licenses.asl20;
+    inherit (music-assistant.meta) maintainers;
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d5b47cbd5970..d63dc14c2a1e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -478,6 +478,8 @@ self: super: with self; {
 
   aiosasl = callPackage ../development/python-modules/aiosasl { };
 
+  aiosendspin = callPackage ../development/python-modules/aiosendspin { };
+
   aiosenz = callPackage ../development/python-modules/aiosenz { };
 
   aioserial = callPackage ../development/python-modules/aioserial { };
