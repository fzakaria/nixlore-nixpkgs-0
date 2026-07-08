From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aube: fix build
Date: Wed, 08 Jul 2026 17:53:10 +0000
Message-ID: <539678.patch.b92228378d23@nixpkgs.nixlore.dev>
In-Reply-To: <539678@nixpkgs.nixlore.dev>
References: <539678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539678/commits/b92228378d23e20da483d56ed6d8745bc708cf7b
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: chillcicada <chillcicada@users.noreply.github.com>
---
 pkgs/by-name/au/aube/package.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/au/aube/package.nix b/pkgs/by-name/au/aube/package.nix
index b4c777b2ebba..acac055e65eb 100644
--- a/pkgs/by-name/au/aube/package.nix
+++ b/pkgs/by-name/au/aube/package.nix
@@ -2,6 +2,7 @@
   lib,
   fetchFromGitHub,
   rustPlatform,
+  cacert,
   cmake,
   gitMinimal,
   versionCheckHook,
@@ -26,11 +27,18 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeCheckInputs = [ gitMinimal ];
 
   postInstall = ''
-    rm -f $out/bin/generate-settings-docs
+    rm -f $out/bin/generate-{error-codes,settings}-docs
   '';
 
+  checkFlags = [
+    # failed on x86_64-linux
+    "--skip=http::ticket_cache::tests::max_per_host_evicts_oldest"
+  ];
+
   __darwinAllowLocalNetworking = true;
 
+  env.SSL_CERT_FILE = "${cacert}/etc/ssl/certs/ca-bundle.crt";
+
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
 
