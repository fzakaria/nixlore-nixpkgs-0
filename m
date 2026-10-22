From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] particle-cli: prune deps before installation
Date: Thu, 22 Oct 2026 01:58:11 +0000
Message-ID: <577155.patch.7861031a126c@nixpkgs.nixlore.dev>
In-Reply-To: <577155@nixpkgs.nixlore.dev>
References: <577155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577155/commits/7861031a126c1319a44f551c0beec0b37c105304
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~80mb of space on installation
---
 pkgs/by-name/pa/particle-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/pa/particle-cli/package.nix b/pkgs/by-name/pa/particle-cli/package.nix
index a1743386a1ca..11f9c8ddd6c3 100644
--- a/pkgs/by-name/pa/particle-cli/package.nix
+++ b/pkgs/by-name/pa/particle-cli/package.nix
@@ -24,7 +24,7 @@ buildNpmPackage (finalAttrs: {
   ];
 
   dontNpmBuild = true;
-  dontNpmPrune = true;
+  dontNpmPrune = false;
 
   postInstall = ''
     install -D -t $out/etc/udev/rules.d \
