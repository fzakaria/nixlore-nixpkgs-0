From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/38] php86Extensions.smbclient: mark broken
Date: Sun, 04 Oct 2026 22:07:52 +0000
Message-ID: <570303.patch.763679a13a74@nixpkgs.nixlore.dev>
In-Reply-To: <570303@nixpkgs.nixlore.dev>
References: <570303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570303/commits/763679a13a74865a2b23e757e35d457609edb1df
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 462bcfbad14fed85807130f38c7a4b37233c0a7b)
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
