From: "Lyn" <me@fugi.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] joplin-desktop: only pull in libGL as buildInput on linux
Date: Mon, 19 Oct 2026 19:33:23 +0000
Message-ID: <576082.patch.6518fe22c429@nixpkgs.nixlore.dev>
In-Reply-To: <576082@nixpkgs.nixlore.dev>
References: <576082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576082/commits/6518fe22c429dd58fd86a1ca36712217fc3fa537
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 00484a43af88bc0bd0ddf5f2837b3a5a4e9e1e02)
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
 
