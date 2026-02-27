From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.soundcloudpy: init at 0.1.4
Date: Fri, 27 Feb 2026 02:29:17 +0000
Message-ID: <494559.patch.8bdf36992c6f@nixpkgs.nixlore.dev>
In-Reply-To: <494559@nixpkgs.nixlore.dev>
References: <494559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494559/commits/8bdf36992c6f282a2af4b93532ba8093112d50e1
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Emily <git@emilylange.de>
---
 .../python-modules/soundcloudpy/default.nix   | 38 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/soundcloudpy/default.nix

diff --git a/pkgs/development/python-modules/soundcloudpy/default.nix b/pkgs/development/python-modules/soundcloudpy/default.nix
new file mode 100644
index 000000000000..40cf007f6c4d
--- /dev/null
+++ b/pkgs/development/python-modules/soundcloudpy/default.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  aiohttp,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "soundcloudpy";
+  version = "0.1.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "music-assistant";
+    repo = "soundcloudpy";
+    tag = finalAttrs.version;
+    hash = "sha256-NuL6VIAssvYiGWqioMtf3Brw/G8Vt2P4/57l3k3db9g=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    aiohttp
+  ];
+
+  # has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "soundcloudpy" ];
+
+  meta = {
+    description = "Client for async connection to the Soundcloud api";
+    homepage = "https://github.com/music-assistant/SoundcloudPy";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ SuperSandro2000 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 018d05fc4efd..1ae04e7540cc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -17844,6 +17844,8 @@ self: super: with self; {
 
   soundcloud-v2 = callPackage ../development/python-modules/soundcloud-v2 { };
 
+  soundcloudpy = callPackage ../development/python-modules/soundcloudpy { };
+
   sounddevice = callPackage ../development/python-modules/sounddevice { };
 
   soundfile = callPackage ../development/python-modules/soundfile { };
