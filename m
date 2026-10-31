From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] music-assistant: 2.10.8 -> 2.10.9
Date: Sat, 31 Oct 2026 03:20:05 +0000
Message-ID: <581249.patch.ab2703c1573a@nixpkgs.nixlore.dev>
In-Reply-To: <581249@nixpkgs.nixlore.dev>
References: <581249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581249/commits/ab2703c1573a09ecb1698ea897287b0101b8297e
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/music-assistant/server/compare/2.10.8...2.10.9

Changelog: https://github.com/music-assistant/server/releases/tag/2.10.9
---
 .../music-assistant/fix-sendspin-tests-parallel.patch | 11 -----------
 pkgs/by-name/mu/music-assistant/package.nix           |  7 ++-----
 pkgs/by-name/mu/music-assistant/providers.nix         |  2 +-
 3 files changed, 3 insertions(+), 17 deletions(-)
 delete mode 100644 pkgs/by-name/mu/music-assistant/fix-sendspin-tests-parallel.patch

diff --git a/pkgs/by-name/mu/music-assistant/fix-sendspin-tests-parallel.patch b/pkgs/by-name/mu/music-assistant/fix-sendspin-tests-parallel.patch
deleted file mode 100644
index 98a628e08c8e..000000000000
--- a/pkgs/by-name/mu/music-assistant/fix-sendspin-tests-parallel.patch
+++ /dev/null
@@ -1,11 +0,0 @@
-diff --git a/tests/common.py b/tests/common.py
---- a/tests/common.py
-+++ b/tests/common.py
-@@ -121,6 +121,7 @@ def use_ephemeral_server_ports() -> Iterator[None]:
-     with (
-         patch("music_assistant.controllers.webserver.controller.DEFAULT_SERVER_PORT", 0),
-         patch("music_assistant.controllers.streams.controller.DEFAULT_PORT", 0),
-+        patch("music_assistant.providers.sendspin.provider.SENDSPIN_SERVER_PORT", 0),
-         patch("music_assistant.controllers.webserver.controller.DEFAULT_HOST", LOOPBACK_IP),
-         patch("music_assistant.controllers.streams.controller.DEFAULT_HOST", LOOPBACK_IP),
-         # keep address detection off the host's real interfaces
diff --git a/pkgs/by-name/mu/music-assistant/package.nix b/pkgs/by-name/mu/music-assistant/package.nix
index d76473efcc89..8aeaf9722099 100644
--- a/pkgs/by-name/mu/music-assistant/package.nix
+++ b/pkgs/by-name/mu/music-assistant/package.nix
@@ -82,7 +82,7 @@ assert
 
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "music-assistant";
-  version = "2.10.8";
+  version = "2.10.9";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -90,7 +90,7 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     owner = "music-assistant";
     repo = "server";
     tag = finalAttrs.version;
-    hash = "sha256-czoI/RdZ/hUQQbw7NmS//7DSujawwMahTWaDV+jchsw=";
+    hash = "sha256-li2rdPMT4Jn6DCK6Rc+GJD9l2ggiHFvM3WRcy1eU7fw=";
   };
 
   patches = [
@@ -131,9 +131,6 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     # E   IndexError: tuple index out of range
     ./fix-webserver-tests-in-sandbox.patch
 
-    # Avoid Sendspin port collisions in parallel test run.
-    ./fix-sendspin-tests-parallel.patch
-
     # As providers must be configured through the nixos module, there is no gain
     # if Music Assistant tries to enable some of them without the proper dependencies.
     ./disable-default-provider.diff
diff --git a/pkgs/by-name/mu/music-assistant/providers.nix b/pkgs/by-name/mu/music-assistant/providers.nix
index 5b114be0e2f0..a1e0861567d2 100644
--- a/pkgs/by-name/mu/music-assistant/providers.nix
+++ b/pkgs/by-name/mu/music-assistant/providers.nix
@@ -1,7 +1,7 @@
 # Do not edit manually, run ./update-providers.py
 
 {
-  version = "2.10.8";
+  version = "2.10.9";
   builtins = [
     "builtin"
     "coverartarchive"
