From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] nfs-ganesha: fix mount.9P tool
Date: Fri, 10 Oct 2025 13:03:19 +0000
Message-ID: <450676.patch.cd223ffbbe89@nixpkgs.nixlore.dev>
In-Reply-To: <450676@nixpkgs.nixlore.dev>
References: <450676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450676/commits/cd223ffbbe892089cadd32098f7d1102544bfe68
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nf/nfs-ganesha/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/nf/nfs-ganesha/package.nix b/pkgs/by-name/nf/nfs-ganesha/package.nix
index 67851173cd49..a916ab1c85fd 100644
--- a/pkgs/by-name/nf/nfs-ganesha/package.nix
+++ b/pkgs/by-name/nf/nfs-ganesha/package.nix
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
   '';
 
   postInstall = ''
-    install -Dm755 $src/src/tools/mount.9P $tools/bin/mount.9P
+    install -Dm755 ../tools/mount.9P $tools/bin/mount.9P
   ''
   + lib.optionalString useDbus ''
     # Policy for D-Bus statistics interface
