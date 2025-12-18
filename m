From: "Yueh-Shun Li" <shamrocklee@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/10] tests.fetchurl: add urls-simple
Date: Thu, 18 Dec 2025 01:00:53 +0000
Message-ID: <471851.patch.7c4673bbb848@nixpkgs.nixlore.dev>
In-Reply-To: <471851@nixpkgs.nixlore.dev>
References: <471851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471851/commits/7c4673bbb8483c711489ec71e1a7e1bfddd0e81a
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/fetchurl/tests.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/build-support/fetchurl/tests.nix b/pkgs/build-support/fetchurl/tests.nix
index c89368a6d209..0610aaf805a0 100644
--- a/pkgs/build-support/fetchurl/tests.nix
+++ b/pkgs/build-support/fetchurl/tests.nix
@@ -6,6 +6,7 @@
   jq,
   moreutils,
   emptyFile,
+  hello,
   ...
 }:
 let
@@ -138,4 +139,13 @@ in
     # have to fallback to fetching the previously-built derivation from
     # tarballs.nixos.org, which provides pre-built derivation outputs.
   };
+
+  urls-simple = testers.invalidateFetcherByDrvHash fetchurl {
+    name = "test-fetchurl-urls-simple";
+    urls = [
+      "http://broken"
+      hello.src.resolvedUrl
+    ];
+    hash = hello.src.outputHash;
+  };
 }
