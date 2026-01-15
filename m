From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] samba.tests.cross: make it fail due to disallowed references
Date: Thu, 15 Jan 2026 15:05:54 +0000
Message-ID: <480390.patch.b78fd11bc695@nixpkgs.nixlore.dev>
In-Reply-To: <480390@nixpkgs.nixlore.dev>
References: <480390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480390/commits/b78fd11bc695c145b4ad27a9cbb4df31998c0ae6
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/samba/4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
index 55664fb5418d..2b0a7f76eab3 100644
--- a/pkgs/servers/samba/4.x.nix
+++ b/pkgs/servers/samba/4.x.nix
@@ -317,6 +317,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   disallowedReferences = lib.optionals isCross [
     buildPackages.python3Packages.python
+    buildPackages.runtimeShellPackage
   ];
 
   passthru.tests = {
