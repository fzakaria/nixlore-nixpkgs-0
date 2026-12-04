From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] zlib: only use github sources
Date: Fri, 04 Dec 2026 17:51:31 +0000
Message-ID: <597588.patch.6ff157737aec@nixpkgs.nixlore.dev>
In-Reply-To: <597588@nixpkgs.nixlore.dev>
References: <597588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597588/commits/6ff157737aecda1fe44e10525be827f663d020e3
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the tarball from github releases has been present on all recent
releases, so let us just use tthat one.
---
 pkgs/by-name/zl/zlib/package.nix | 17 ++++-------------
 1 file changed, 4 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/zl/zlib/package.nix b/pkgs/by-name/zl/zlib/package.nix
index 0c9693d2a4eb..afc87f6aabf6 100644
--- a/pkgs/by-name/zl/zlib/package.nix
+++ b/pkgs/by-name/zl/zlib/package.nix
@@ -32,19 +32,10 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "zlib";
   version = "1.4";
 
-  src =
-    let
-      inherit (finalAttrs) version;
-    in
-    fetchurl {
-      urls = [
-        # This URL works for 1.2.13 only; hopefully also for future releases.
-        "https://github.com/madler/zlib/releases/download/v${version}/zlib-${version}.tar.gz"
-        # Stable archive path, but captcha can be encountered, causing hash mismatch.
-        "https://www.zlib.net/fossils/zlib-${version}.tar.gz"
-      ];
-      hash = "sha256-At0Vl4NnenScBK290CtVuKK8x+BU9Rt2tUkZmpFq1YQ=";
-    };
+  src = fetchurl {
+    url = "https://github.com/madler/zlib/releases/download/v${finalAttrs.version}/zlib-${finalAttrs.version}.tar.gz";
+    hash = "sha256-At0Vl4NnenScBK290CtVuKK8x+BU9Rt2tUkZmpFq1YQ=";
+  };
 
   patches = [
     # https://github.com/madler/zlib/pull/1296
