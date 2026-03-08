From: "Vincenzo Mantova" <1962985+xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] texliveFullWithDocs: init
Date: Sun, 08 Mar 2026 10:50:30 +0000
Message-ID: <497867.patch.44c09bd2f21a@nixpkgs.nixlore.dev>
In-Reply-To: <497867@nixpkgs.nixlore.dev>
References: <497867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497867/commits/44c09bd2f21a288b673e78218292153ce07a006d
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e3a4627bc111..10fda9882c58 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1745,6 +1745,8 @@ with pkgs;
     texliveSmall
     texliveTeTeX
     ;
+  # alias to trigger a build of all texdoc containers
+  texliveFullWithDocs = texliveFull.withDocs;
   texlivePackages = recurseIntoAttrs (lib.mapAttrs (_: v: v.build) texlive.pkgs);
 
   futhark = haskell.lib.compose.justStaticExecutables haskellPackages.futhark;
