From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: require big-parallel system feature
Date: Sun, 28 Jun 2026 04:24:04 +0000
Message-ID: <536195.patch.4dd449d23243@nixpkgs.nixlore.dev>
In-Reply-To: <536195@nixpkgs.nixlore.dev>
References: <536195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536195/commits/4dd449d232439498293fe62ae355f87c5338fb20
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we allocate a build slot that is too small for the amount of
work this package build requires.

(cherry picked from commit 54d67fe2555e90ca7cfbbb36dcc125fd16fe5945)
---
 pkgs/by-name/fr/freecad/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 5e04316c6f8d..84ea9b6761bd 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -146,6 +146,9 @@ freecad-utils.makeCustomizable (
       };
     };
 
+    # 6.9k object files, cuts down build time from 2-3 hours to 15 minutes
+    requiredSystemFeatures = [ "big-parallel" ];
+
     meta = {
       homepage = "https://www.freecad.org";
       description = "General purpose Open Source 3D CAD/MCAD/CAx/CAE/PLM modeler";
