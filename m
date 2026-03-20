From: "Alois Wohlschlager" <alois1@gmx-topmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] lixPackageSets.*.lix: remove unneeded libsodium dependency
Date: Fri, 20 Mar 2026 10:41:36 +0000
Message-ID: <501581.patch.4f8cd41882f1@nixpkgs.nixlore.dev>
In-Reply-To: <501581@nixpkgs.nixlore.dev>
References: <501581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501581/commits/4f8cd41882f1d13bf53b639fe75297fc0d2847d1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In ce375feadf84cdffebeaa89ff4a8109e4a443121, by accident the conditional
libsodium was introduced in addition to the previously existing unconditional
one, instead of replacing it. Correct this mistake now.

(cherry picked from commit 97b8213725b290e74e3b01ec8639109c81c660f9)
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
