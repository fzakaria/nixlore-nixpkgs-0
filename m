From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] feedr: 0.7.0 -> 0.8.0
Date: Sun, 17 May 2026 10:21:05 +0000
Message-ID: <521211.patch.80e96803d40f@nixpkgs.nixlore.dev>
In-Reply-To: <521211@nixpkgs.nixlore.dev>
References: <521211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521211/commits/80e96803d40f699574423176e85d37cb166a1a19
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bahdotsh/feedr/compare/v0.7.0...v0.8.0

Changelog: https://github.com/bahdotsh/feedr/releases/tag/v0.8.0
---
 pkgs/by-name/fe/feedr/package.nix | 15 ++++++++++++---
 1 file changed, 12 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fe/feedr/package.nix b/pkgs/by-name/fe/feedr/package.nix
index 9cbb36278125..9273b99d63bf 100644
--- a/pkgs/by-name/fe/feedr/package.nix
+++ b/pkgs/by-name/fe/feedr/package.nix
@@ -12,16 +12,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "feedr";
-  version = "0.7.0";
+  version = "0.8.0";
+
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "bahdotsh";
     repo = "feedr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5s4QgkUX27WNrTyzyYDQjf4VjKD0Kdkicjf7hlO9OKE=";
+    hash = "sha256-x8FypbvuAzARc/Jy9kSfSVSSVUsTTdLJU9ihNWpUbak=";
   };
 
-  cargoHash = "sha256-3xSvqj2kW0lOFUzkAbBJThJx6u7f1tSk1qgFdm2tVfg=";
+  cargoHash = "sha256-bUZnaAKlbNCOoMYufBZSHu2QLtxsrur3Cdmpd5y4Sw8=";
 
   nativeBuildInputs = [
     pkg-config
@@ -41,6 +43,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # event loop thread panicked
     "--skip=test_problematic_feeds"
     "--skip=test_reddit_style_atom_feeds"
+    "--skip=test_extract_article_rejects_non_http_scheme"
+    # bind 127.0.0.1: Os { code: 1, kind: PermissionDenied, message: "Operation not permitted" }
+    "--skip=test_extract_article_rejects_non_html_content_type"
+    "--skip=test_extract_article_follows_safe_redirect_to_public_target"
+    "--skip=test_extract_article_does_not_send_authorization_header"
+    "--skip=test_extract_article_rejects_oversized_content_length"
+    "--skip=test_extract_article_rejects_redirect_into_private_ip_via_safe_client"
   ];
 
   doInstallCheck = true;
