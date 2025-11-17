From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] termimage: fix build
Date: Mon, 17 Nov 2025 04:10:19 +0000
Message-ID: <462461.patch.e35647179d37@nixpkgs.nixlore.dev>
In-Reply-To: <462461@nixpkgs.nixlore.dev>
References: <462461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462461/commits/e35647179d3743a90188fc927bc16d5d01d210a1
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/termimage/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/te/termimage/package.nix b/pkgs/by-name/te/termimage/package.nix
index 4c7cb47c66a0..a709121cf69b 100644
--- a/pkgs/by-name/te/termimage/package.nix
+++ b/pkgs/by-name/te/termimage/package.nix
@@ -22,6 +22,8 @@ rustPlatform.buildRustPackage rec {
     ronn
   ];
 
+  env.RUSTFLAGS = "-Adangerous_implicit_autorefs";
+
   postInstall = ''
     ronn --roff --organization="termimage developers" termimage.md
     installManPage termimage.1
