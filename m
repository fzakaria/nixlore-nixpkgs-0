From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjfx21: use gradle_8 instead of gradle_7 to fix build
Date: Wed, 12 Nov 2025 08:50:21 +0000
Message-ID: <460885.patch.6faa494efe6d@nixpkgs.nixlore.dev>
In-Reply-To: <460885@nixpkgs.nixlore.dev>
References: <460885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460885/commits/6faa494efe6d3b4cbb58f423b5bcca16ac7e5b36
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gradle_7 is marked as insecure, but openjfx21 still builds fine.
openjfx17 still requires gradle_7.

(cherry picked from commit fc70de6505fc12e2a3faf9e2f7564199d4dd71c4)
---
 pkgs/by-name/op/openjfx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index aef6b92888fc..7f37b9cc15dc 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -57,7 +57,7 @@ let
   atLeast21 = lib.versionAtLeast featureVersion "21";
   atLeast23 = lib.versionAtLeast featureVersion "23";
 
-  gradle_openjfx = if atLeast23 then gradle_8 else gradle_7;
+  gradle_openjfx = if atLeast21 then gradle_8 else gradle_7;
 in
 
 assert lib.assertMsg (lib.pathExists sourceFile)
