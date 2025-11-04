From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openjfx21: use gradle_8 instead of gradle_7 to fix build
Date: Tue, 04 Nov 2025 17:38:06 +0000
Message-ID: <458536.patch.fc70de6505fc@nixpkgs.nixlore.dev>
In-Reply-To: <458536@nixpkgs.nixlore.dev>
References: <458536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458536/commits/fc70de6505fc12e2a3faf9e2f7564199d4dd71c4
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gradle_7 is marked as insecure, but openjfx21 still builds fine.
openjfx17 still requires gradle_7.
---
 pkgs/by-name/op/openjfx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openjfx/package.nix b/pkgs/by-name/op/openjfx/package.nix
index 0b15ba7706c6..54bb72f34520 100644
--- a/pkgs/by-name/op/openjfx/package.nix
+++ b/pkgs/by-name/op/openjfx/package.nix
@@ -57,7 +57,7 @@ let
   atLeast21 = lib.versionAtLeast featureVersion "21";
   atLeast23 = lib.versionAtLeast featureVersion "23";
 
-  gradle_openjfx = if atLeast23 then gradle_8 else gradle_7;
+  gradle_openjfx = if atLeast21 then gradle_8 else gradle_7;
 in
 
 assert lib.assertMsg (lib.pathExists sourceFile)
