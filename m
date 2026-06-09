From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] fontconfig: `strictDeps` & `__structuredAttrs`
Date: Tue, 09 Jun 2026 22:54:22 +0000
Message-ID: <530122.patch.78700722b7a6@nixpkgs.nixlore.dev>
In-Reply-To: <530122@nixpkgs.nixlore.dev>
References: <530122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530122/commits/78700722b7a68f9c5d75b2fb0770dd4a71475097
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix store make-content-addressed` gives the same path
before and after this change
---
 pkgs/development/libraries/fontconfig/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/libraries/fontconfig/default.nix b/pkgs/development/libraries/fontconfig/default.nix
index c30fc7de65e5..c4e43e703aa8 100644
--- a/pkgs/development/libraries/fontconfig/default.nix
+++ b/pkgs/development/libraries/fontconfig/default.nix
@@ -67,6 +67,8 @@ stdenv.mkDerivation (finalAttrs: {
     "ac_cv_va_copy=C99"
   ];
 
+  __structuredAttrs = true;
+  strictDeps = true;
   enableParallelBuilding = true;
 
   doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
