From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] meshcentral: 1.1.56 -> 1.1.57
Date: Sun, 22 Feb 2026 13:15:34 +0000
Message-ID: <493026.patch.4105e8c73229@nixpkgs.nixlore.dev>
In-Reply-To: <493026@nixpkgs.nixlore.dev>
References: <493026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493026/commits/4105e8c73229b78c17f8612b617a1adeac79e160
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshcentral/package.nix | 10 ++--------
 1 file changed, 2 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/me/meshcentral/package.nix b/pkgs/by-name/me/meshcentral/package.nix
index 9df5f02d9acb..eb91e3ecc5af 100644
--- a/pkgs/by-name/me/meshcentral/package.nix
+++ b/pkgs/by-name/me/meshcentral/package.nix
@@ -2,18 +2,17 @@
   lib,
   buildNpmPackage,
   fetchFromGitHub,
-  fetchpatch,
 }:
 
 buildNpmPackage (finalAttrs: {
   pname = "meshcentral";
-  version = "1.1.56";
+  version = "1.1.57";
 
   src = fetchFromGitHub {
     owner = "Ylianst";
     repo = "MeshCentral";
     tag = finalAttrs.version;
-    hash = "sha256-tISK6EmWCIDEkUB6CpIW3+eH2JyTam5URlhYpSkGsrw=";
+    hash = "sha256-tXv4AWFLBoaHraSTYbEuNjdxnB3tYyAYq5xPe4jRcmw=";
   };
 
   npmDepsHash = "sha256-Etpf964Rb4fOty7RdyClQelyLMLVJhSQQB4fLgnf6AE=";
@@ -25,11 +24,6 @@ buildNpmPackage (finalAttrs: {
     # main file as a module, and thus nothing happens when it runs. We remove
     # this conditional since we never use this as a module.
     ./run.patch
-    # Bring back package.json. See: https://github.com/Ylianst/MeshCentral/issues/7643
-    (fetchpatch {
-      url = "https://github.com/Ylianst/MeshCentral/commit/a5d27530eac148c8671bc502bbcdb21efb512079.patch";
-      hash = "sha256-jmH2eVIRhZZ0sElU0o5yhSzVeItNdw4B5mnzGBiFFXM=";
-    })
   ];
 
   dontNpmBuild = true;
