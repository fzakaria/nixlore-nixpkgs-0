From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] phpExtensions.oci8: disable updateScript, one version per PHP version
Date: Tue, 10 Nov 2026 03:33:46 +0000
Message-ID: <585891.patch.e11096f7739c@nixpkgs.nixlore.dev>
In-Reply-To: <585891@nixpkgs.nixlore.dev>
References: <585891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585891/commits/e11096f7739c14d8c84aede73cc5c8fd3f6fb2e3
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/development/php-packages/oci8/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/php-packages/oci8/default.nix b/pkgs/development/php-packages/oci8/default.nix
index 6c749443822d..ad4d9e67fc52 100644
--- a/pkgs/development/php-packages/oci8/default.nix
+++ b/pkgs/development/php-packages/oci8/default.nix
@@ -28,6 +28,9 @@ buildPecl {
 
   inherit (versionData) version sha256;
 
+  # One version and hash per PHP version, which nix-update cannot update
+  passthru.updateScript = null;
+
   buildInputs = [ oracle-instantclient ];
   configureFlags = [ "--with-oci8=shared,instantclient,${oracle-instantclient.lib}/lib" ];
 
