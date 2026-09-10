From: "Leonid Shevtsov" <leonid@shevtsov.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mailtrap-local: enable __structuredAttrs
Date: Thu, 10 Sep 2026 11:57:49 +0000
Message-ID: <561895.patch.9b920afa60aa@nixpkgs.nixlore.dev>
In-Reply-To: <561895@nixpkgs.nixlore.dev>
References: <561895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561895/commits/9b920afa60aaedda4cc3b2d8b43b02df581c7b30
X-GitHub-Login: leonid-shevtsov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Required by nixpkgs-vet (NPV-166) for new packages.

Co-authored-by: Cursor <cursoragent@cursor.com>
---
 pkgs/by-name/ma/mailtrap-local/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ma/mailtrap-local/package.nix b/pkgs/by-name/ma/mailtrap-local/package.nix
index fc8664518463..c32c95532d07 100644
--- a/pkgs/by-name/ma/mailtrap-local/package.nix
+++ b/pkgs/by-name/ma/mailtrap-local/package.nix
@@ -60,6 +60,8 @@ buildGo126Module (finalAttrs: {
   pname = "mailtrap-local";
   inherit src version vendorHash;
 
+  __structuredAttrs = true;
+
   env.CGO_ENABLED = 0;
 
   ldflags = [
