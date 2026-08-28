From: "DarkOnion0" <darkonion0@clapot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] drawio: add updateScript
Date: Fri, 28 Aug 2026 10:01:15 +0000
Message-ID: <557343.patch.b4d160aa463b@nixpkgs.nixlore.dev>
In-Reply-To: <557343@nixpkgs.nixlore.dev>
References: <557343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557343/commits/b4d160aa463bf952a75cd5eaa395521bf91fe695
X-GitHub-Login: DarkOnion0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dr/drawio/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/dr/drawio/package.nix b/pkgs/by-name/dr/drawio/package.nix
index 189ee6175251..f552bfa22e40 100644
--- a/pkgs/by-name/dr/drawio/package.nix
+++ b/pkgs/by-name/dr/drawio/package.nix
@@ -10,6 +10,7 @@
   darwin,
   nodejs,
   electron,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -123,6 +124,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Desktop version of draw.io for creating diagrams";
     homepage = "https://about.draw.io/";
