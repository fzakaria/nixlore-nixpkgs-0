From: "Jasi" <normalc@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nmh: fetch from mirror instead of savannah cgit snapshot
Date: Thu, 24 Jul 2025 01:12:20 +0000
Message-ID: <427926.patch.ec87d00e29fb@nixpkgs.nixlore.dev>
In-Reply-To: <427926@nixpkgs.nixlore.dev>
References: <427926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427926/commits/ec87d00e29fb548bd01d2724fff29b7258e5c241
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolves non-determinism issue.
---
 pkgs/by-name/nm/nmh/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nm/nmh/package.nix b/pkgs/by-name/nm/nmh/package.nix
index f4426b4b68dc..42c92b00db0e 100644
--- a/pkgs/by-name/nm/nmh/package.nix
+++ b/pkgs/by-name/nm/nmh/package.nix
@@ -6,7 +6,7 @@
   coreutils,
   cyrus_sasl,
   db,
-  fetchFromSavannah,
+  fetchurl,
   flex,
   gdbm,
   liblockfile,
@@ -20,10 +20,10 @@
 stdenv.mkDerivation (finalAttrs: {
   pname = "nmh";
   version = "1.8";
-  src = fetchFromSavannah {
-    repo = "nmh";
-    rev = finalAttrs.version;
-    hash = "sha256-ShAdinvBA7guVBhjqTelBRiUzyo5KqHcawlQS9kXtqs=";
+
+  src = fetchurl {
+    url = "mirror://savannah/${finalAttrs.pname}/${finalAttrs.pname}-${finalAttrs.version}.tar.gz";
+    hash = "sha256-Nmzgzj+URzAvVWcAkmnIuziC2AjzPu+shbo2fodchhU=";
   };
 
   patches = [ ./reproducible-build-date.patch ];
