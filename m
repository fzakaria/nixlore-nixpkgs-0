From: "Alexandre Esteves" <alexfmpe@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.strongweak: patch bounds
Date: Mon, 28 Sep 2026 17:34:53 +0000
Message-ID: <567958.patch.39bb946ab9ce@nixpkgs.nixlore.dev>
In-Reply-To: <567958@nixpkgs.nixlore.dev>
References: <567958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567958/commits/39bb946ab9ce44371b69633290eec2bd96777777
X-GitHub-Login: alexfmpe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c8b67d51fa78..d3ea9571086d 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1642,6 +1642,14 @@ with haskellLib;
   # https://github.com/raehik/rerefined/issues/2
   rerefined = doJailbreak super.rerefined;
 
+  # 2026-09-28: allow QuickCheck 2.16
+  # https://github.com/raehik/strongweak/pull/5
+  strongweak = appendPatch (fetchpatch {
+    name = "bump-bounds.patch";
+    url = "https://github.com/raehik/strongweak/commit/1757ec7e349cfa5769967ece4d855e405e15e474.patch";
+    sha256 = "sha256-IndGHlsbQ9673s0uawLR+FL/83QVLqSny4k9Sd0xT/U";
+  }) super.strongweak;
+
   # 2026-09-13: allow QuickCheck 2.16
   # https://github.com/muesli4/table-layout/issues/62
   table-layout = doJailbreak super.table-layout;
