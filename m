From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests/pnpm: add opencloud
Date: Wed, 03 Jun 2026 22:01:35 +0000
Message-ID: <527755.patch.994e6bd462d9@nixpkgs.nixlore.dev>
In-Reply-To: <527755@nixpkgs.nixlore.dev>
References: <527755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527755/commits/994e6bd462d9b384727ba9cf53888abad577ea87
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/pnpm/default.nix | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/pkgs/test/pnpm/default.nix b/pkgs/test/pnpm/default.nix
index 27938a8a0405..3a75e146cafa 100644
--- a/pkgs/test/pnpm/default.nix
+++ b/pkgs/test/pnpm/default.nix
@@ -1,8 +1,18 @@
-{ callPackage, lib }:
+{
+  callPackage,
+  lib,
+  opencloud,
+}:
+
 {
   pnpm-empty-lockfile = callPackage ./pnpm-empty-lockfile { };
   pnpm-fixup-state-db = callPackage ./pnpm-fixup-state-db { };
   pnpm-workspaces = lib.recurseIntoAttrs (callPackage ./pnpm-workspaces { });
   pnpm_11_v3 = callPackage ./pnpm_11_v3 { };
   pnpm_11_v4 = callPackage ./pnpm_11_v4 { };
+
+  # pnpm reverse dependencies that don't have a top-level package
+  opencloud = lib.recurseIntoAttrs {
+    inherit (opencloud.passthru) web idp-web;
+  };
 }
