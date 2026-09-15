From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskellPackages.proto3-suite: support swagger2 2.9
Date: Tue, 15 Sep 2026 14:04:50 +0000
Message-ID: <563594.patch.7defa9ebc881@nixpkgs.nixlore.dev>
In-Reply-To: <563594@nixpkgs.nixlore.dev>
References: <563594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563594/commits/7defa9ebc881ba061355e49dbaa48a32e61dcd38
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index e52d3f01ff8b..8f12988e2708 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2800,6 +2800,12 @@ with haskellLib;
   proto3-suite = lib.pipe super.proto3-suite [
     dontCheck
     doJailbreak
+    (appendPatch (fetchpatch {
+      # https://github.com/awakesecurity/proto3-suite/pull/313 krank:ignore-line
+      name = "support-swagger-2.9.patch";
+      url = "https://github.com/awakesecurity/proto3-suite/commit/da9ec95900de7155c98e7936274b769b5760c636.patch";
+      sha256 = "sha256-YNRaz2VzNRZI1QFbKX2lzBoiFvaZjb8nCdsv8jiE1Gk";
+    }))
   ];
 
   optparse-generic = appendPatch (fetchpatch {
