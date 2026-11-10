From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/11] phpExtensions.decimal: disable updateScript, PECL lags GitHub tags
Date: Tue, 10 Nov 2026 03:33:45 +0000
Message-ID: <585891.patch.36f9f77bc060@nixpkgs.nixlore.dev>
In-Reply-To: <585891@nixpkgs.nixlore.dev>
References: <585891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585891/commits/36f9f77bc0600baf8bcfd6272ff5c42b3517248d
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/php-packages/decimal/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/php-packages/decimal/default.nix b/pkgs/development/php-packages/decimal/default.nix
index af0cdce75e13..bcc6fb510c98 100644
--- a/pkgs/development/php-packages/decimal/default.nix
+++ b/pkgs/development/php-packages/decimal/default.nix
@@ -13,6 +13,9 @@ buildPecl {
   version = version;
   hash = "sha256-it8w8hOLYwtCZoDYhaP5k5TD/pQLtj37K2lSESF80ok=";
 
+  # The source is a PECL tarball and PECL lacks releases that GitHub tags have (2.0.2)
+  passthru.updateScript = null;
+
   buildInputs = [ mpdecimal ];
   configureFlags = [ "--with-libmpdec-path=${mpdecimal}" ];
 
