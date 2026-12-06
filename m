From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildHomeAssistantComponent: fix manifest check when cross compiling
Date: Sun, 06 Dec 2026 16:53:09 +0000
Message-ID: <598369.patch.a5ea8814bb2b@nixpkgs.nixlore.dev>
In-Reply-To: <598369@nixpkgs.nixlore.dev>
References: <598369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598369/commits/a5ea8814bb2b831689086757654c1a296106c6ad
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../build-custom-component/manifest-requirements-check-hook.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix
index bb091bd0e1b4..dfa95ab57d6b 100644
--- a/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix
+++ b/pkgs/servers/home-assistant/build-custom-component/manifest-requirements-check-hook.nix
@@ -7,7 +7,7 @@
 makeSetupHook {
   name = "manifest-check-hook";
   substitutions = {
-    pythonCheckInterpreter = python3Packages.python.interpreter;
+    pythonCheckInterpreter = python3Packages.python.pythonOnBuildForHost.interpreter;
     checkManifest = ./check_manifest.py;
   };
   meta.license = lib.licenses.mit;
