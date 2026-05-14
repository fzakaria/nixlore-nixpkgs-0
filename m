From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mopidy-iris: turn off Google Analytics per default
Date: Thu, 14 May 2026 21:10:44 +0000
Message-ID: <520209.patch.e37f833de747@nixpkgs.nixlore.dev>
In-Reply-To: <520209@nixpkgs.nixlore.dev>
References: <520209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520209/commits/e37f833de747c982a1e8476b9d22a53b8a111eef
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mopidy/iris.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/applications/audio/mopidy/iris.nix b/pkgs/applications/audio/mopidy/iris.nix
index 42d4333358aa..b5f7c628cc37 100644
--- a/pkgs/applications/audio/mopidy/iris.nix
+++ b/pkgs/applications/audio/mopidy/iris.nix
@@ -20,6 +20,12 @@ pythonPackages.buildPythonApplication (finalAttrs: {
     hash = "sha256-Fc0LktN8pCRnrvk9uudXu10J3XfrRbdGlcDKXFNQzmQ=";
   };
 
+  postPatch = ''
+    # turn off Google Analytics per default
+    substituteInPlace src/js/store/index.js \
+      --replace-fail 'allow_reporting: true' 'allow_reporting: false'
+  '';
+
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
     hash = "sha256-aQHq80SLaOPOANYV+aDTWC/bxfc1it5iDeRJ8L5iuEU=";
