From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] actool: 2.1.2 -> 2.2.1
Date: Tue, 02 Jun 2026 10:03:09 +0000
Message-ID: <527073.patch.abf0f8e4fc51@nixpkgs.nixlore.dev>
In-Reply-To: <527073@nixpkgs.nixlore.dev>
References: <527073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527073/commits/abf0f8e4fc51cf1b146a686e390bbbd4161f69bc
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/actool/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ac/actool/package.nix b/pkgs/by-name/ac/actool/package.nix
index d511bafbed37..22b49c2ade94 100644
--- a/pkgs/by-name/ac/actool/package.nix
+++ b/pkgs/by-name/ac/actool/package.nix
@@ -3,19 +3,22 @@
   fetchFromGitHub,
   rustPlatform,
   icu,
+  nix-update-script,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "actool";
-  version = "2.1.2";
+  version = "2.2.1";
 
   src = fetchFromGitHub {
     owner = "viraptor";
     repo = "actool";
     tag = finalAttrs.version;
-    hash = "sha256-LN35yD9iynU1sCkp5kWL9jUgRIvNTkssherTBaSBenU=";
+    hash = "sha256-+KSJo9kWvgaDkH+09oWDuQaljm78LeULVomu7xVwLak=";
   };
 
-  cargoHash = "sha256-Fw/0KmFDqXs3IjqnoYfvdrQS3QzF7QhIwmTRt18JEq4=";
+  cargoHash = "sha256-wpoPWQAxb/LN4EuLx1d5XrRgr1iP2mfbRyS3zb7C66k=";
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Apple's actool reimplementation";
