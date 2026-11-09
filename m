From: "Malix - Alix Brunet" <alixbrunetcontact@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] weave: add libgit2 to buildInputs
Date: Mon, 09 Nov 2026 19:22:37 +0000
Message-ID: <585655.patch.a7451e9ad283@nixpkgs.nixlore.dev>
In-Reply-To: <585655@nixpkgs.nixlore.dev>
References: <585655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585655/commits/a7451e9ad28307133221514403446b54d3b4848f
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/weave/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/we/weave/package.nix b/pkgs/by-name/we/weave/package.nix
index 916fd46e8e2b..3fb785cdab2e 100644
--- a/pkgs/by-name/we/weave/package.nix
+++ b/pkgs/by-name/we/weave/package.nix
@@ -7,6 +7,7 @@
   versionCheckHook,
   pkg-config,
   openssl,
+  libgit2,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -47,7 +48,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   nativeBuildInputs = [ pkg-config ];
-  buildInputs = [ openssl ];
+  buildInputs = [
+    libgit2
+    openssl
+  ];
 
   # crates/weave-driver/tests/public_properties.rs, added after 0.3.6,
   # shells out to git to build a conflicted merge and then abort it.
