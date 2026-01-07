From: "Akihiro Saiki" <sk@myuu.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdash: fix build with gcc15
Date: Wed, 07 Jan 2026 13:55:32 +0000
Message-ID: <477746.patch.9a32887b0e1b@nixpkgs.nixlore.dev>
In-Reply-To: <477746@nixpkgs.nixlore.dev>
References: <477746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477746/commits/9a32887b0e1b51ed4cd36065da47ef451a7bfa31
X-GitHub-Login: Nanamiiiii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kd/kdash/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/kd/kdash/package.nix b/pkgs/by-name/kd/kdash/package.nix
index b3069ab51b10..fffee971aa87 100644
--- a/pkgs/by-name/kd/kdash/package.nix
+++ b/pkgs/by-name/kd/kdash/package.nix
@@ -31,6 +31,9 @@ rustPlatform.buildRustPackage rec {
     xorg.xcbutil
   ];
 
+  # Fix for build failure with gcc15
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   cargoHash = "sha256-72DuM64wj8WW6soagodOFIeHvVn1CPpb1T3Y7GQYsbs=";
 
   meta = {
