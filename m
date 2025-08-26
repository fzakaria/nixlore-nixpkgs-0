From: "Marc Scholten" <marc@digitallyinduced.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.stripe-{concepts,signature,wreq}: jailbreak
Date: Tue, 26 Aug 2025 15:49:11 +0000
Message-ID: <437163.patch.951376cede0c@nixpkgs.nixlore.dev>
In-Reply-To: <437163@nixpkgs.nixlore.dev>
References: <437163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437163/commits/951376cede0c69d8746d9cbb94080e0cc774832a
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index ef113a223d1a..efa4ac57f498 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -3239,6 +3239,11 @@ with haskellLib;
 
   # 2025-8-26: Too strict bounds on containers and text, see: https://github.com/stackbuilders/inflections-hs/pull/83
   inflections = doJailbreak super.inflections;
+
+  # 2025-8-26: Too strict bounds on base <=4.19, see https://github.com/typeclasses/stripe/pull/11
+  stripe-concepts = doJailbreak super.stripe-concepts;
+  stripe-signature = doJailbreak super.stripe-signature;
+  stripe-wreq = doJailbreak super.stripe-wreq;
 }
 // import ./configuration-tensorflow.nix { inherit pkgs haskellLib; } self super
 
