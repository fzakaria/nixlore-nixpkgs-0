From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.nvfetcher: jailbreak
Date: Fri, 19 Sep 2025 19:20:47 +0000
Message-ID: <444422.patch.e39c1fb83d42@nixpkgs.nixlore.dev>
In-Reply-To: <444422@nixpkgs.nixlore.dev>
References: <444422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444422/commits/e39c1fb83d4271d6427fa73da16d05cd6e505845
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index f908013800ca..6da545b0bc18 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3433,6 +3433,12 @@ with haskellLib;
   # 2025-5-15: Too strict bounds on base <4.19, see: https://github.com/zachjs/sv2v/issues/317
   sv2v = doJailbreak super.sv2v;
 
+  # 2025-09-20: New revision already on hackage.
+  nvfetcher = lib.pipe super.nvfetcher [
+    (warnAfterVersion "0.7.0.0")
+    doJailbreak
+  ];
+
   # 2025-06-25: Upper bounds of transformers and bytestring too strict,
   # as haskore 0.2.0.8 was released in 2016 and is quite outdated.
   # Tests fail with:
