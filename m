From: "sternenseemann" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/73] haskellPackages.dom-parser: fix build with text >= 2.1.2
Date: Wed, 15 Oct 2025 13:11:58 +0000
Message-ID: <452254.patch.196420387de8@nixpkgs.nixlore.dev>
In-Reply-To: <452254@nixpkgs.nixlore.dev>
References: <452254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452254/commits/196420387de80f050324a19d3db7fb9de1c64fbb
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/haskell-modules/configuration-common.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 1523e9b8f699..88b27c07d28c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1637,6 +1637,15 @@ with haskellLib;
     unmarkBroken
   ];
 
+  # Unreleased patch fixing compilation with text >= 2.1.2
+  dom-parser = appendPatches [
+    (pkgs.fetchpatch {
+      name = "dom-parser-text-2.1.2.patch";
+      url = "https://github.com/typeable/dom-parser/commit/b8d9af75595072026a1706e94750dba55e65326b.patch";
+      hash = "sha256-c7ea0YCtXhv4u+pTuxcWoISa+yV2oEtxS/RmC6Bbx1M=";
+    })
+  ] super.dom-parser;
+
   # Requires jsaddle-webkit2gtk to build outside of pkgsCross.ghcjs
   # which requires a version of libsoup that's marked as insecure
   reflex-dom = dontDistribute super.reflex-dom;
