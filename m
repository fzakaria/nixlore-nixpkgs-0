From: "Lyn" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] joplin-desktop: only pull in libGL as buildInput on linux
Date: Fri, 21 Aug 2026 19:39:09 +0000
Message-ID: <555177.patch.00484a43af88@nixpkgs.nixlore.dev>
In-Reply-To: <555177@nixpkgs.nixlore.dev>
References: <555177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555177/commits/00484a43af88bc0bd0ddf5f2837b3a5a4e9e1e02
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joplin-desktop/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/joplin-desktop/package.nix b/pkgs/by-name/jo/joplin-desktop/package.nix
index 373ff8ac9261..b003c063c6b2 100644
--- a/pkgs/by-name/jo/joplin-desktop/package.nix
+++ b/pkgs/by-name/jo/joplin-desktop/package.nix
@@ -71,10 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     })
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libGL
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [
     libnotify
   ];
 
