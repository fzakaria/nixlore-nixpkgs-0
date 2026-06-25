From: "Michael Wang" <michael_wzq@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rpcbind: 1.2.6 -> 1.2.9 https://sourceforge.net/projects/rpcbind/files/rpcbind/1.2.9/
Date: Thu, 25 Jun 2026 04:28:41 +0000
Message-ID: <535136.patch.c3a1f8a83810@nixpkgs.nixlore.dev>
In-Reply-To: <535136@nixpkgs.nixlore.dev>
References: <535136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535136/commits/c3a1f8a838106b2e191350256c88861d2287b4e5
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rp/rpcbind/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/rp/rpcbind/package.nix b/pkgs/by-name/rp/rpcbind/package.nix
index 4ecf858d9e16..2dcdc8577d40 100644
--- a/pkgs/by-name/rp/rpcbind/package.nix
+++ b/pkgs/by-name/rp/rpcbind/package.nix
@@ -10,14 +10,14 @@
   systemd,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "rpcbind";
-  version = "1.2.6";
+  version = "1.2.9";
 
   src = fetchgit {
     url = "git://git.linux-nfs.org/projects/steved/rpcbind.git";
-    rev = "c0c89b3bf2bdf304a5fe3cab626334e0cdaf1ef2";
-    hash = "sha256-aidETIZaQYzC3liDGM915wyBWpMrn4OudxEcFS/Iucw=";
+    rev = "refs/tags/rpcbind-${builtins.replaceStrings [ "." ] [ "_" ] finalAttrs.version}";
+    hash = "sha256-uiUGSCUkFTFl+hqzXgJEjl4WZCcMi+QxuAGmY0g+fs4=";
   };
 
   patches = [
@@ -48,9 +48,9 @@ stdenv.mkDerivation {
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
     homepage = "https://linux-nfs.org/";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ zwang20 ];
     longDescription = ''
       Universal addresses to RPC program number mapper.
     '';
   };
-}
+})
