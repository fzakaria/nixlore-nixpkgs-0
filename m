From: "Ryan Hendrickson" <ryan.hendrickson@alum.mit.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zet: fix build
Date: Sun, 16 Nov 2025 21:06:12 +0000
Message-ID: <462376.patch.491260a91e73@nixpkgs.nixlore.dev>
In-Reply-To: <462376@nixpkgs.nixlore.dev>
References: <462376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462376/commits/491260a91e730c21c106503dd9073111a8460eb3
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zet/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ze/zet/package.nix b/pkgs/by-name/ze/zet/package.nix
index 0a6b95bb02f5..769eb380f5f9 100644
--- a/pkgs/by-name/ze/zet/package.nix
+++ b/pkgs/by-name/ze/zet/package.nix
@@ -21,6 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # https://github.com/yarrow/zet/pull/7
   checkType = "debug";
 
+  env.RUSTFLAGS = "-Amismatched_lifetime_syntaxes";
+
   meta = {
     description = "CLI utility to find the union, intersection, set difference, etc of files considered as sets of lines";
     mainProgram = "zet";
