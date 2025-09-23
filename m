From: "Samuel Tardieu" <sam@rfc1149.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extractpdfmark: link with iconv explicitly on Darwin
Date: Tue, 23 Sep 2025 17:59:47 +0000
Message-ID: <445598.patch.fee2f05dff3b@nixpkgs.nixlore.dev>
In-Reply-To: <445598@nixpkgs.nixlore.dev>
References: <445598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445598/commits/fee2f05dff3b02bd37c108f821d9e41cb6ca0ca1
X-GitHub-Login: samueltardieu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extractpdfmark/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/ex/extractpdfmark/package.nix b/pkgs/by-name/ex/extractpdfmark/package.nix
index fd4820b872bc..2d9a6b97cbf8 100644
--- a/pkgs/by-name/ex/extractpdfmark/package.nix
+++ b/pkgs/by-name/ex/extractpdfmark/package.nix
@@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
     ./gettext-0.25.patch
   ];
 
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    NIX_LDFLAGS = "-liconv";
+  };
+
   strictDeps = true;
 
   nativeBuildInputs = [
