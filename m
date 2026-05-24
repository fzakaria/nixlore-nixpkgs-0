From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpv: drop dev output from mpv-unwrapped
Date: Sun, 24 May 2026 01:13:24 +0000
Message-ID: <523500.patch.83b0650b9194@nixpkgs.nixlore.dev>
In-Reply-To: <523500@nixpkgs.nixlore.dev>
References: <523500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523500/commits/83b0650b9194203c777f5ee5cda51feb136fa022
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
index d08eaaae4562..80839d681f22 100644
--- a/pkgs/by-name/mp/mpv/package.nix
+++ b/pkgs/by-name/mp/mpv/package.nix
@@ -107,8 +107,7 @@ symlinkJoin {
   pname = "mpv-with-scripts";
   inherit (mpv-unwrapped) version;
 
-  # TODO: don't link all mpv outputs
-  paths = [ mpv-unwrapped.all ];
+  paths = map (m: mpv-unwrapped.${m}) (lib.filter (o: o != "dev") mpv-unwrapped.outputs);
 
   nativeBuildInputs = [ makeBinaryWrapper ];
 
