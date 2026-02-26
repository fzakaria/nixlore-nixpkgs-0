From: "Florian RICHER" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] husky: 8.0.3 -> 9.1.7
Date: Thu, 26 Feb 2026 15:07:10 +0000
Message-ID: <494397.patch.99c1c4b80854@nixpkgs.nixlore.dev>
In-Reply-To: <494397@nixpkgs.nixlore.dev>
References: <494397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494397/commits/99c1c4b80854b21bdca66d36b5492219755fadf2
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hu/husky/package.nix | 37 ++++++++++++++++++++++++-------
 1 file changed, 29 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/hu/husky/package.nix b/pkgs/by-name/hu/husky/package.nix
index e97d02d42084..24fe9383b68a 100644
--- a/pkgs/by-name/hu/husky/package.nix
+++ b/pkgs/by-name/hu/husky/package.nix
@@ -2,27 +2,48 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
+
+  nix-update-script,
 }:
 
-buildNpmPackage rec {
+buildNpmPackage (finalAttrs: {
   pname = "husky";
-  version = "8.0.3";
+  version = "9.1.7";
 
   src = fetchFromGitHub {
     owner = "typicode";
     repo = "husky";
-    rev = "v${version}";
-    hash = "sha256-KoF2+vikgFyCGjfKeaqkC720UVMuvCIn9ApDPKbudsA=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rjj6kG0f9dbwc3MOS3sXBp1tNOfbOgWAQzm7MbImMk8=";
   };
 
-  npmDepsHash = "sha256-u1dndTKvInobva+71yI2vPiwrW9vqzAJ2sDAqT9YJsg=";
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin
+    install -Dm755 bin.js husky -t $out/lib/node_modules/husky
+    install -Dm644 index.js -t $out/lib/node_modules/husky
+    ln -s ../lib/node_modules/husky/bin.js $out/bin/husky
+
+    runHook postInstall
+  '';
+
+  # The project is dependency free
+  dontNpmBuild = true;
+  forceEmptyCache = true;
+  npmDepsHash = "sha256-68/85gX0/9wZNOTpiy3AHqTW6FU9RoaeCKf8IQPOqys=";
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Git hooks made easy";
     mainProgram = "husky";
     homepage = "https://github.com/typicode/husky";
-    changelog = "https://github.com/typicode/husky/releases/tag/v${version}";
+    changelog = "https://github.com/typicode/husky/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      iamanaws
+      mrdev023
+    ];
   };
-}
+})
