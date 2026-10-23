From: "Peder Bergebakken Sundt" <pbsds@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] f3d: simplify thumbnailer patching
Date: Fri, 23 Oct 2026 07:23:55 +0000
Message-ID: <577695.patch.da32a7486e9e@nixpkgs.nixlore.dev>
In-Reply-To: <577695@nixpkgs.nixlore.dev>
References: <577695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577695/commits/da32a7486e9e3f0f507eb779627e4842436d0793
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/f3/f3d/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/f3/f3d/package.nix b/pkgs/by-name/f3/f3d/package.nix
index 3d5d0726e410..335b5d70bceb 100644
--- a/pkgs/by-name/f3/f3d/package.nix
+++ b/pkgs/by-name/f3/f3d/package.nix
@@ -86,11 +86,9 @@ stdenv.mkDerivation rec {
   ];
 
   postInstall = ''
-    for thumbnailer in $out/share/thumbnailers/f3d-plugin-*.thumbnailer; do
-      substituteInPlace $thumbnailer \
-        --replace-fail "TryExec=f3d" "TryExec=$out/bin/f3d" \
-        --replace-fail "Exec=f3d" "Exec=$out/bin/f3d"
-    done
+    substituteInPlace $out/share/thumbnailers/f3d-plugin-*.thumbnailer \
+      --replace-fail "TryExec=f3d" "TryExec=$out/bin/f3d" \
+      --replace-fail "Exec=f3d" "Exec=$out/bin/f3d"
   '';
 
   meta = {
