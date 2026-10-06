From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php86Extensions.smbclient: mark broken
Date: Tue, 06 Oct 2026 19:36:11 +0000
Message-ID: <570991.patch.462bcfbad14f@nixpkgs.nixlore.dev>
In-Reply-To: <570991@nixpkgs.nixlore.dev>
References: <570991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570991/commits/462bcfbad14fed85807130f38c7a4b37233c0a7b
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/php-packages/smbclient/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/php-packages/smbclient/default.nix b/pkgs/development/php-packages/smbclient/default.nix
index 7b24722ec623..b81b965322db 100644
--- a/pkgs/development/php-packages/smbclient/default.nix
+++ b/pkgs/development/php-packages/smbclient/default.nix
@@ -1,6 +1,7 @@
 {
   buildPecl,
   lib,
+  php,
   samba,
   pkg-config,
 }:
@@ -16,6 +17,7 @@ buildPecl {
   buildInputs = [ samba ];
 
   meta = {
+    broken = lib.versionAtLeast php.version "8.6";
     description = "PHP wrapper for libsmbclient";
     license = lib.licenses.bsd2;
     homepage = "https://github.com/eduardok/libsmbclient-php";
