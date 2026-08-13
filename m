From: "Mae PUGIN" <48982737+mornepousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freecad: add missing graphviz runtime dependency
Date: Thu, 13 Aug 2026 20:28:33 +0000
Message-ID: <552411.patch.664ce4140720@nixpkgs.nixlore.dev>
In-Reply-To: <552411@nixpkgs.nixlore.dev>
References: <552411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552411/commits/664ce4140720ce1e35275839ce4bb13a1adbdf9e
X-GitHub-Login: mornepousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/freecad/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index 0a150cb57fe0..fd82870893dc 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   fetchpatch,
   fmt,
+  graphviz,
   gts,
   hdf5,
   libGLU,
@@ -133,6 +134,7 @@ freecad-utils.makeCustomizable (
     qtWrapperArgs =
       let
         binPath = lib.makeBinPath [
+          graphviz
           libredwg
           which # for locating tools
         ];
