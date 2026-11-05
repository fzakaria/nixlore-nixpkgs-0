From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rubberband: `strictDeps` & `__structuredAttrs`
Date: Thu, 05 Nov 2026 21:30:32 +0000
Message-ID: <583792.patch.1fd0107d95e1@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/1fd0107d95e1dd7afe8774aac9827726d2f0013a
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

does not change the output (modulo output path)
---
 pkgs/by-name/ru/rubberband/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ru/rubberband/package.nix b/pkgs/by-name/ru/rubberband/package.nix
index 37d0efb578b7..3a6353598bf1 100644
--- a/pkgs/by-name/ru/rubberband/package.nix
+++ b/pkgs/by-name/ru/rubberband/package.nix
@@ -33,6 +33,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./0001-Fix-an-error-with-libcxx-21.patch
   ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     pkg-config
     meson
