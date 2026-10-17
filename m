From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] firefly-iii: include releaseTarball in updateScript
Date: Sat, 17 Oct 2026 16:44:02 +0000
Message-ID: <575327.patch.b82fa4b57020@nixpkgs.nixlore.dev>
In-Reply-To: <575327@nixpkgs.nixlore.dev>
References: <575327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575327/commits/b82fa4b570204d2f925f3f1abcdef6ceaf0fe912
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nix-update requires fetchzip to have a pname and version, otherwise it
won't update the hash.
Including the version also ensures that the hash is invalidated on update.

(cherry picked from commit 8cc96f91523e6e2bcd8c7e35f9e826a7a7cbeb30)
---
 pkgs/by-name/fi/firefly-iii/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fi/firefly-iii/package.nix b/pkgs/by-name/fi/firefly-iii/package.nix
index 52ad6fb4aa49..690620a9915d 100644
--- a/pkgs/by-name/fi/firefly-iii/package.nix
+++ b/pkgs/by-name/fi/firefly-iii/package.nix
@@ -17,6 +17,8 @@ let
 
   # Release tarball contains translations downloaded from crowdin
   releaseTarball = fetchzip {
+    pname = "firefly-iii-release-tarball";
+    inherit version;
     url = "https://github.com/firefly-iii/firefly-iii/releases/download/v${version}/FireflyIII-v${version}.tar.gz";
     stripRoot = false;
     hash = "sha256-ejXSfrsmHfbR5KpVo9VxXEsJWZ2ejS55JPl9P/6QzH8=";
@@ -68,8 +70,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     tests = nixosTests.firefly-iii;
     updateScript = nix-update-script {
       extraArgs = [
-        "--version-regex"
-        "v(\\d+\\.\\d+\\.\\d+)"
+        "--version-regex=v(\\d+\\.\\d+\\.\\d+)"
+        "--subpackage=releaseTarball"
       ];
     };
   };
