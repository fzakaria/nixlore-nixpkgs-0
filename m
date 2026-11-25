From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] libxml2_13: fix CVE-2026-76781
Date: Wed, 25 Nov 2026 10:07:05 +0000
Message-ID: <592968.patch.c0bb05e7af5e@nixpkgs.nixlore.dev>
In-Reply-To: <592968@nixpkgs.nixlore.dev>
References: <592968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592968/commits/c0bb05e7af5ea39b23a67464f7cc34c417c2863f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9009c1a116f76c49f0f806b5ff23d382d07c68cc)
---
 pkgs/development/libraries/libxml2/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
index 96b6611a298e..5894bb2d133f 100644
--- a/pkgs/development/libraries/libxml2/default.nix
+++ b/pkgs/development/libraries/libxml2/default.nix
@@ -44,6 +44,14 @@ let
           hash = "sha256-DcPZl6rOuP6aycK+1EHUgPX4YWDAH+ctAZtOI48QO2Q=";
           excludes = [ "test/catalogs/test.sh" ];
         })
+
+        (fetchpatch {
+          name = "CVE-2026-76781.patch";
+          url = "https://gitlab.gnome.org/GNOME/libxml2/-/commit/c63248941708bc1d2e3a4292954593312212f6ca.patch";
+          hash = "sha256-Xz6quAmfKi0tsr3FLpF6w7S1aJUzKhPJ4EW7ig2aL8g=";
+          # other files are only test related and don't apply cleanly
+          includes = [ "catalog.c" ];
+        })
       ];
       freezeUpdateScript = true;
       extraMeta = {
