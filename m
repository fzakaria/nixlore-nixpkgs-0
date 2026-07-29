From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyclone: unstable-2023-09-12->0.9.3
Date: Wed, 29 Jul 2026 01:03:18 +0000
Message-ID: <546899.patch.48b312ef86f6@nixpkgs.nixlore.dev>
In-Reply-To: <546899@nixpkgs.nixlore.dev>
References: <546899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546899/commits/48b312ef86f69712e0a32cc9cfcd65a092b5a7a8
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cy/cyclone/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cy/cyclone/package.nix b/pkgs/by-name/cy/cyclone/package.nix
index 408cc0c230fe..e98d4a4a5961 100644
--- a/pkgs/by-name/cy/cyclone/package.nix
+++ b/pkgs/by-name/cy/cyclone/package.nix
@@ -5,15 +5,15 @@
   puredata,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "cyclone";
-  version = "unstable-2023-09-12";
+  version = "0.9.3";
 
   src = fetchFromGitHub {
     owner = "porres";
     repo = "pd-cyclone";
-    rev = "7c470fb03db66057a2198843b635ac3f1abde84d";
-    hash = "sha256-ixfnmeoRzV0qEOOIxCV1361t3d59fwxjHWhz9uXQ2ps=";
+    tag = "cyclone_${finalAttrs.version}";
+    hash = "sha256-nAnokWcy3Rd1nFctAb6F3DBwryQvB39zkFRos8sB0Ao=";
   };
 
   buildInputs = [ puredata ];
@@ -40,4 +40,4 @@ stdenv.mkDerivation {
     ];
     platforms = lib.platforms.linux;
   };
-}
+})
