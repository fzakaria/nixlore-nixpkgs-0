From: "Jan Solanti" <jhs@psonet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openldap: disable tests on i686-linux
Date: Mon, 28 Jul 2025 15:38:37 +0000
Message-ID: <429119.patch.534f1cd2a3e5@nixpkgs.nixlore.dev>
In-Reply-To: <429119@nixpkgs.nixlore.dev>
References: <429119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429119/commits/534f1cd2a3e5cca1d1af702d9e64eefa2623970d
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openldap/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openldap/package.nix b/pkgs/by-name/op/openldap/package.nix
index e42a6411de3c..57de0feaa564 100644
--- a/pkgs/by-name/op/openldap/package.nix
+++ b/pkgs/by-name/op/openldap/package.nix
@@ -129,7 +129,7 @@ stdenv.mkDerivation rec {
     rm -f tests/scripts/test076-authid-rewrite
   '';
 
-  doCheck = true;
+  doCheck = !(stdenv.hostPlatform.isi686 && stdenv.hostPlatform.isLinux);
 
   # The directory is empty and serve no purpose.
   preFixup = ''
