From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.hledger_1_50: use hledger-lib_1_50
Date: Fri, 10 Oct 2025 21:40:05 +0000
Message-ID: <450808.patch.5d14c28808ef@nixpkgs.nixlore.dev>
In-Reply-To: <450808@nixpkgs.nixlore.dev>
References: <450808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450808/commits/5d14c28808efd2dd1ff9ced76de05547c8151368
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise the build fails with

    Encountered missing or private dependencies:
        hledger-lib >=1.50 && <1.51
---
 pkgs/development/haskell-modules/configuration-common.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 3bdae5481620..816222eed545 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1727,6 +1727,10 @@ with haskellLib;
   # https://github.com/haskell-servant/servant-ekg/issues/15
   servant-ekg = doJailbreak super.servant-ekg;
 
+  hledger_1_50 = super.hledger_1_50.override {
+    hledger-lib = self.hledger-lib_1_50;
+  };
+
   # it wants to build a statically linked binary by default
   hledger-flow = overrideCabal (drv: {
     postPatch = (drv.postPatch or "") + ''
