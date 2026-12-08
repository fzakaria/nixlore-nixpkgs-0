From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskellPackages.cryptostore: use crypton
Date: Tue, 08 Dec 2026 13:04:22 +0000
Message-ID: <599234.patch.2c081308bb70@nixpkgs.nixlore.dev>
In-Reply-To: <599234@nixpkgs.nixlore.dev>
References: <599234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599234/commits/2c081308bb702f1791c7ff61f8f24d16504ed99b
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 .../haskell-modules/configuration-common.nix        | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 384cc2e9246f..2412413736ba 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2329,6 +2329,19 @@ with haskellLib;
     '';
   }) super.crypton-x509-system;
 
+  cryptostore = enableCabalFlag "use_crypton" (
+    super.cryptostore.override {
+      asn1-encoding = self.crypton-asn1-encoding;
+      asn1-types = self.crypton-asn1-types;
+      cryptonite = self.crypton;
+      hourglass = self.time-hourglass;
+      memory = self.ram;
+      pem = self.crypton-pem;
+      x509 = self.crypton-x509;
+      x509-validation = self.crypton-x509-validation;
+    }
+  );
+
   # Likely fallout from the crypton issues
   # exception: HandshakeFailed (Error_Protocol "bad PubKeyALG_Ed448 signature for ecdhparams" DecryptError)
   tls = dontCheckIf (
