From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pdnsd: update upstream repo
Date: Thu, 24 Sep 2026 20:43:41 +0000
Message-ID: <566636.patch.ffc3e89d9e77@nixpkgs.nixlore.dev>
In-Reply-To: <566636@nixpkgs.nixlore.dev>
References: <566636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566636/commits/ffc3e89d9e77f1acc2e20d59af272d3f35143647
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pd/pdnsd/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/pd/pdnsd/package.nix b/pkgs/by-name/pd/pdnsd/package.nix
index ab2f7690280d..d191058be04c 100644
--- a/pkgs/by-name/pd/pdnsd/package.nix
+++ b/pkgs/by-name/pd/pdnsd/package.nix
@@ -1,17 +1,19 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
   fetchpatch,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pdnsd";
-  version = "1.2.9a-par";
+  version = "1.2.9a";
 
-  src = fetchurl {
-    url = "http://members.home.nl/p.a.rombouts/pdnsd/releases/pdnsd-${finalAttrs.version}.tar.gz";
-    sha256 = "0yragv5zk77a1hfkpnsh17vvsw8b14d6mzfng4bb7i58rb83an5v";
+  src = fetchFromGitHub {
+    owner = "kwarunek";
+    repo = "pdnsd";
+    tag = finalAttrs.version;
+    hash = "sha256-+uJ4qPKH7Hg2SDYsug2gQZ4U8gk7318ibWAdditle6M=";
   };
 
   patches =
