From: =?utf-8?q?Cl=C3=A9ment?= <git@drawbu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] log4shib: 1.0.9 -> 2.0.1
Date: Fri, 25 Sep 2026 12:53:30 +0000
Message-ID: <566838.patch.3e0399449f1e@nixpkgs.nixlore.dev>
In-Reply-To: <566838@nixpkgs.nixlore.dev>
References: <566838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566838/commits/3e0399449f1e52827f68a2f439655d18f75a8a71
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/log4shib/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/lo/log4shib/package.nix b/pkgs/by-name/lo/log4shib/package.nix
index b022c89c2b85..c4d53de8eb0b 100644
--- a/pkgs/by-name/lo/log4shib/package.nix
+++ b/pkgs/by-name/lo/log4shib/package.nix
@@ -3,29 +3,26 @@
   stdenv,
   fetchFromCodeberg,
   autoreconfHook,
-  unstableGitUpdater,
+  gitUpdater,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "log4shib";
-  version = "1.0.9";
+  version = "2.0.1";
 
   src = fetchFromCodeberg {
     owner = "Shibboleth";
     repo = "cpp-log4shib";
     tag = finalAttrs.version;
-    hash = "sha256-PcIkn8LuB4zdYiV0LDM+pzDxeWdS1PiXQox2bGhhORs=";
+    hash = "sha256-EoVg+u8t8h8HZrXHg+854+Az0tN9shPPyl6oTSjKqYg=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  env.CXXFLAGS = "-std=c++11";
-
-  passthru.updateScript = unstableGitUpdater { };
+  passthru.updateScript = gitUpdater { };
 
   meta = {
     description = "Forked version of log4cpp that has been created for the Shibboleth project";
-    mainProgram = "log4shib-config";
     maintainers = with lib.maintainers; [ drawbu ];
     license = lib.licenses.lgpl21;
     homepage = "http://log4cpp.sf.net";
