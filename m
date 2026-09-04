From: "sterni" <sternenseemann@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.pandoc: update test fixtures for djot-0.1.4.2
Date: Fri, 04 Sep 2026 18:41:56 +0000
Message-ID: <559974.patch.a9a8567628e6@nixpkgs.nixlore.dev>
In-Reply-To: <559974@nixpkgs.nixlore.dev>
References: <559974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559974/commits/a9a8567628e6df240449616a46972eb735086fa1
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix           | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 4f592d4dd16f..95cba40ab63c 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -898,6 +898,16 @@ with haskellLib;
     doJailbreak
   ];
 
+  # Update test suite fixtures for latest version of djot
+  pandoc = appendPatches [
+    (pkgs.fetchpatch {
+      name = "pandoc-tests-djot-0.1.4.2.patch";
+      url = "https://github.com/jgm/pandoc/commit/8139d6bc1ca23c3f08b8850d821ad46cf883dd19.patch";
+      hash = "sha256-fCrwSLM2ek1FwIxZ2m7Ki4WpOd/qdiwnU/oIT/DucOE=";
+      includes = [ "test/writer.djot" ];
+    })
+  ] super.pandoc;
+
   # Too strict upper bound on data-default-class (< 0.2)
   # https://github.com/stackbuilders/dotenv-hs/issues/203
   dotenv = doJailbreak super.dotenv;
