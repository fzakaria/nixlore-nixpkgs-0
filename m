From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.botan-low: fix `base64Decode` against botan 3.12.0
Date: Thu, 07 May 2026 21:42:11 +0000
Message-ID: <517819.patch.8b668f5b99ca@nixpkgs.nixlore.dev>
In-Reply-To: <517819@nixpkgs.nixlore.dev>
References: <517819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517819/commits/8b668f5b99ca9fa60d9e257d919e1fd2b7026572
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-common.nix          | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ef0381a6c58b..1e7a3762b10a 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3351,6 +3351,17 @@ with haskellLib;
   stripe-concepts = doJailbreak super.stripe-concepts;
   stripe-signature = doJailbreak super.stripe-signature;
   stripe-wreq = doJailbreak super.stripe-wreq;
+
+  # 2026-05-08: fix `base64Decode` failing against botan 3.12.0, which now rejects
+  # a NULL output pointer in `botan_base64_decode`. Drop once upstream releases
+  # a botan-low containing the fix.
+  # https://github.com/haskell-cryptography/botan/pull/126
+  botan-low = appendPatch (pkgs.fetchpatch2 {
+    url = "https://github.com/haskell-cryptography/botan/commit/95c9befcdd9aaecae87396398afcb8c88e7550c4.patch";
+    relative = "botan-low";
+    excludes = [ "CHANGELOG.md" ];
+    hash = "sha256-EO/9KRLarGiE38iV1hf4a1eU6EtxQ46U0kPUgFsN5iQ=";
+  }) super.botan-low;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
