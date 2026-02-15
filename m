From: "robert jakub" <rj@project2.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lgpio: fix build
Date: Sun, 15 Feb 2026 12:06:51 +0000
Message-ID: <490646.patch.cadce7741ba8@nixpkgs.nixlore.dev>
In-Reply-To: <490646@nixpkgs.nixlore.dev>
References: <490646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490646/commits/cadce7741ba8d88e71ba7aede87e7288643d7191
X-GitHub-Login: robertjakub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lg/lgpio/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lg/lgpio/package.nix b/pkgs/by-name/lg/lgpio/package.nix
index 21051bcfa660..c3fb1caf639d 100644
--- a/pkgs/by-name/lg/lgpio/package.nix
+++ b/pkgs/by-name/lg/lgpio/package.nix
@@ -36,6 +36,8 @@ mkDerivation rec {
     swig
   ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   preConfigure = lib.optionalString (pyProject != "") ''
     cd ${pyProject}
   '';
