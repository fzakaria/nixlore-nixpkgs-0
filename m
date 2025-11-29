From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lixPackageSets.*.lix: remove unneeded libsodium dependency
Date: Sat, 29 Nov 2025 10:59:49 +0000
Message-ID: <466226.patch.97b8213725b2@nixpkgs.nixlore.dev>
In-Reply-To: <466226@nixpkgs.nixlore.dev>
References: <466226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466226/commits/97b8213725b290e74e3b01ec8639109c81c660f9
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In ce375feadf84cdffebeaa89ff4a8109e4a443121, by accident the conditional
libsodium was introduced in addition to the previously existing unconditional
one, instead of replacing it. Correct this mistake now.
---
 pkgs/tools/package-management/lix/common-lix.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/tools/package-management/lix/common-lix.nix b/pkgs/tools/package-management/lix/common-lix.nix
index f792ad9b561d..5143ab284ead 100644
--- a/pkgs/tools/package-management/lix/common-lix.nix
+++ b/pkgs/tools/package-management/lix/common-lix.nix
@@ -196,7 +196,6 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     capnproto
     editline
-    libsodium
     openssl
     sqlite
     xz
