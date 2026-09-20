From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.patch: patch bounds
Date: Sun, 20 Sep 2026 10:13:48 +0000
Message-ID: <565191.patch.f303b35faaa4@nixpkgs.nixlore.dev>
In-Reply-To: <565191@nixpkgs.nixlore.dev>
References: <565191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565191/commits/f303b35faaa44fba0641cc8bf75ade02856267f8
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 5ff7bb190e7f..b2d443c18873 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1458,6 +1458,13 @@ with haskellLib;
 
   ] super.dhall-lsp-server;
 
+  # No hackage release yet for https://github.com/reflex-frp/patch/pull/66 krank:ignore-line
+  patch = appendPatch (fetchpatch {
+    name = "bump-bounds.patch";
+    url = "https://github.com/reflex-frp/patch/commit/695eb861d0bc75331066a3324885348f0dec6cea.patch";
+    sha256 = "sha256-KNYt1MO84enSOhO4gcw/9QCasFNGbr6m9m6t1gX5o4c";
+  }) super.patch;
+
   # Tests disabled and broken override needed because of missing lib chrome-test-utils: https://github.com/reflex-frp/reflex-dom/issues/392
   reflex-dom-core = lib.pipe super.reflex-dom-core [
     doDistribute
