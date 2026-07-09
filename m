From: "Sebastian Blunt" <nix@sebastianblunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberchef: 11.0.0 -> 11.2.0
Date: Thu, 09 Jul 2026 09:49:22 +0000
Message-ID: <539918.patch.9e602a778e4d@nixpkgs.nixlore.dev>
In-Reply-To: <539918@nixpkgs.nixlore.dev>
References: <539918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539918/commits/9e602a778e4d1e3323d06c3cc2ba8b075d71fb8e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They modified their release naming to include the hash of the git commit
that it's based on, so this adds a commit variable to support that.

(cherry picked from commit 1f3eacd0c6acdc37a5fe8c1f739864979f5768c9)
---
 pkgs/by-name/cy/cyberchef/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cy/cyberchef/package.nix b/pkgs/by-name/cy/cyberchef/package.nix
index 515da83edae1..ecba96cf49f3 100644
--- a/pkgs/by-name/cy/cyberchef/package.nix
+++ b/pkgs/by-name/cy/cyberchef/package.nix
@@ -21,15 +21,16 @@ let
       categories = [ "Development" ];
     }
   );
-  version = "11.0.0";
+  version = "11.2.0";
+  commit = "d358d82cbcb269d764a2deb598a37043bd054f45";
 in
 stdenv.mkDerivation {
   pname = "cyberchef";
   inherit version;
 
   src = fetchzip {
-    url = "https://github.com/gchq/CyberChef/releases/download/v${version}/CyberChef_v${version}.zip";
-    hash = "sha256-Hom0YFel1GVdyx/1q7N93se6uLUVutp0Lu31WNhkPPA=";
+    url = "https://github.com/gchq/CyberChef/releases/download/v${version}/CyberChef_${commit}.zip";
+    hash = "sha256-3DXIrxCefiEYqZOPs8pO5jWdHFj7cPGgrwZcwE4ESPg=";
     stripRoot = false;
   };
 
