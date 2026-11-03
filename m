From: "rntpts" <git@rntpts.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pince: enable structuredAttrs for libptrscan
Date: Tue, 03 Nov 2026 00:13:07 +0000
Message-ID: <582483.patch.badcaf157e77@nixpkgs.nixlore.dev>
In-Reply-To: <582483@nixpkgs.nixlore.dev>
References: <582483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582483/commits/badcaf157e77f6d6946b53f955792c2b42481b48
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pince/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
index 4f49dc2d2d0c..4e70929a50c3 100644
--- a/pkgs/by-name/pi/pince/package.nix
+++ b/pkgs/by-name/pi/pince/package.nix
@@ -23,6 +23,8 @@ let
     pname = "libptrscan";
     version = "0.7.4-unstable-2024-09-13";
 
+    __structuredAttrs = true;
+
     src = fetchFromGitHub {
       owner = "kekeimiku";
       repo = "PointerSearcher-X";
@@ -37,7 +39,7 @@ let
       chmod +w Cargo.lock
     '';
 
-    cargoBuildFlags = [ "-p libptrscan" ];
+    cargoBuildFlags = [ "--package=libptrscan" ];
 
     postInstall = ''
       install -Dm644 libptrscan/ptrscan.py -t "$out"/lib/
