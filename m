From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dioxus-cli: fix vendored system deps
Date: Tue, 06 Oct 2026 20:26:19 +0000
Message-ID: <571033.patch.363e06f4e9fc@nixpkgs.nixlore.dev>
In-Reply-To: <571033@nixpkgs.nixlore.dev>
References: <571033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571033/commits/363e06f4e9fcbbd02d16aace9126d70296dc3ec3
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/di/dioxus-cli/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/di/dioxus-cli/package.nix b/pkgs/by-name/di/dioxus-cli/package.nix
index e3c8ce89f150..f9c15e40761b 100644
--- a/pkgs/by-name/di/dioxus-cli/package.nix
+++ b/pkgs/by-name/di/dioxus-cli/package.nix
@@ -4,6 +4,7 @@
   rustPlatform,
   pkg-config,
   cacert,
+  libgit2,
   openssl,
   rustfmt,
   installShellFiles,
@@ -33,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   env = {
     OPENSSL_NO_VENDOR = 1;
+    LIBGIT2_NO_VENDOR = 1;
   };
 
   nativeBuildInputs = [
@@ -43,6 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   buildInputs = [
+    libgit2
     openssl
   ];
 
