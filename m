From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] by-name-overlay: perf test hoisting let block above super
Date: Tue, 03 Nov 2026 17:31:39 +0000
Message-ID: <582757.patch.457956c0695c@nixpkgs.nixlore.dev>
In-Reply-To: <582757@nixpkgs.nixlore.dev>
References: <582757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582757/commits/457956c0695ca51fa2e5778f251a599f29167555
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 21f33880f5ed949e29090ef1917c0473f66e4bd1)
---
 pkgs/top-level/by-name-overlay.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/by-name-overlay.nix b/pkgs/top-level/by-name-overlay.nix
index 601bca10faa4..c20fb9ec2e59 100644
--- a/pkgs/top-level/by-name-overlay.nix
+++ b/pkgs/top-level/by-name-overlay.nix
@@ -49,9 +49,9 @@ let
   # if the overlay has to be applied multiple times
   packageFiles = mergeAttrsList (mapAttrsToList namesForShard (readDir baseDirectory));
 in
-self: super:
+self:
 let
   # Avoid allocating `{ }` for every package.
   flippedCallPackage = flip self.callPackage { };
 in
-mapAttrs (_attrName: flippedCallPackage) packageFiles
+super: mapAttrs (_attrName: flippedCallPackage) packageFiles
