From: "Can H. Tartanoglu" <gpg@rotas.mozmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_0_16: limit cargo build to server package
Date: Tue, 30 Jun 2026 12:12:23 +0000
Message-ID: <537026.patch.02ccfd5b658f@nixpkgs.nixlore.dev>
In-Reply-To: <537026@nixpkgs.nixlore.dev>
References: <537026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537026/commits/02ccfd5b658f703cdfb23145ca804586c4d618fb
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stalwart_0_16/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
index 311ba8536bb2..608ae1d9a6ab 100644
--- a/pkgs/by-name/st/stalwart_0_16/package.nix
+++ b/pkgs/by-name/st/stalwart_0_16/package.nix
@@ -112,6 +112,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals withFoundationdb [ "foundationdb" ]
   ++ lib.optionals stalwartEnterprise [ "enterprise" ];
 
+  cargoBuildFlags = [
+    "-p"
+    "stalwart"
+  ];
+  cargoTestFlags = finalAttrs.cargoBuildFlags;
+
   doCheck = true;
   nativeCheckInputs = [
     openssl
