From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] taplo: use native-tls to trust the system CA store
Date: Fri, 30 Oct 2026 15:13:52 +0000
Message-ID: <581010.patch.ae4c3e8dcb4d@nixpkgs.nixlore.dev>
In-Reply-To: <581010@nixpkgs.nixlore.dev>
References: <581010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581010/commits/ae4c3e8dcb4d86d5b100a4c8263978b6e47afef4
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

taplo built with the default rustls-tls feature. reqwest then embeds the
webpki-roots trust store, which still contains emSign ECC Root CA - G3.
A cacert update did not change the roots that taplo trusts.

Build with native-tls instead. reqwest then uses OpenSSL on Linux and
Security.framework on Darwin, which read the system CA store.

See #576544.

Assisted-by: Claude Code (claude-opus-5)
(cherry picked from commit 05df0b283b4941b630b613a06891596ed96a45bc)
---
 pkgs/by-name/ta/taplo/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/taplo/package.nix b/pkgs/by-name/ta/taplo/package.nix
index 105b0140ea67..946e9fae6ce0 100644
--- a/pkgs/by-name/ta/taplo/package.nix
+++ b/pkgs/by-name/ta/taplo/package.nix
@@ -46,7 +46,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [ openssl ];
 
-  buildFeatures = lib.optional withLsp "lsp";
+  buildNoDefaultFeatures = true;
+  buildFeatures = [
+    "completions"
+    "lint"
+    "native-tls"
+    "toml-test"
+  ]
+  ++ lib.optional withLsp "lsp";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd taplo \
