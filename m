From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb: backport patch to fix crashes with Akonadi
Date: Mon, 04 May 2026 16:39:17 +0000
Message-ID: <516568.patch.5eff059f6cde@nixpkgs.nixlore.dev>
In-Reply-To: <516568@nixpkgs.nixlore.dev>
References: <516568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516568/commits/5eff059f6cde452670d0f5ec1929f8bdf3d3056d
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recommended by KDE upstream, please tell me if I'm holding
anything wrong.
---
 pkgs/servers/sql/mariadb/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/servers/sql/mariadb/default.nix b/pkgs/servers/sql/mariadb/default.nix
index 4f44473df795..e022c8a767ad 100644
--- a/pkgs/servers/sql/mariadb/default.nix
+++ b/pkgs/servers/sql/mariadb/default.nix
@@ -7,6 +7,7 @@ let
       lib,
       stdenv,
       fetchurl,
+      fetchpatch,
       nixosTests,
       buildPackages,
       # Native buildInputs components
@@ -130,6 +131,11 @@ let
           ./patch/cmake-includedir.patch
           # patch for musl compatibility
           ./patch/include-cstdint-full.patch
+          # fix crash that affects Akonadi
+          (fetchpatch {
+            url = "https://github.com/MariaDB/server/commit/20241132630660c94180f74a00065044dd2ae45c.diff";
+            hash = "sha256-zw514/FeDXMkb4ywhqIRYcM7B3ocRKndPUsW8vgvCJ0=";
+          })
         ]
         # Fixes a build issue as documented on
         # https://jira.mariadb.org/browse/MDEV-26769?focusedCommentId=206073&page=com.atlassian.jira.plugin.system.issuetabpanels:comment-tabpanel#comment-206073
