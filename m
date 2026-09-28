From: "lambda-mike" <61136584+lambda-mike@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] activemq: use finalAttrs to get version
Date: Mon, 28 Sep 2026 10:47:09 +0000
Message-ID: <567827.patch.da0014f6b7f5@nixpkgs.nixlore.dev>
In-Reply-To: <567827@nixpkgs.nixlore.dev>
References: <567827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567827/commits/da0014f6b7f5f26485f7e9b32776b4f4e8447b09
X-GitHub-Login: lambda-mike
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ac/activemq/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ac/activemq/package.nix b/pkgs/by-name/ac/activemq/package.nix
index e9fbecd9eed8..b379657c3186 100644
--- a/pkgs/by-name/ac/activemq/package.nix
+++ b/pkgs/by-name/ac/activemq/package.nix
@@ -4,15 +4,12 @@
   fetchurl,
 }:
 
-let
-  version = "6.2.4";
-in
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "activemq";
-  inherit version;
+  version = "6.2.4";
 
   src = fetchurl {
-    url = "mirror://apache/activemq/${version}/apache-activemq-${version}-bin.tar.gz";
+    url = "mirror://apache/activemq/${finalAttrs.version}/apache-activemq-${finalAttrs.version}-bin.tar.gz";
     hash = "sha256-/jvyO8cDQ666i8J53SXPS5WyBmN5GZwK6TVaDxXxJhM=";
   };
 
@@ -38,4 +35,4 @@ stdenvNoCC.mkDerivation {
     maintainers = [ lib.maintainers.anthonyroussel ];
     platforms = lib.platforms.unix;
   };
-}
+})
