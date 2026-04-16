From: "OPNA2608" <opna2608@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mir: 2.25.2 -> 2.26.0
Date: Thu, 16 Apr 2026 21:52:30 +0000
Message-ID: <510717.patch.859ea72d655b@nixpkgs.nixlore.dev>
In-Reply-To: <510717@nixpkgs.nixlore.dev>
References: <510717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510717/commits/859ea72d655b4dd710e77a0ed25d1c89669e91e0
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mir/common.nix  |  7 ++++++-
 pkgs/servers/mir/default.nix | 15 +++------------
 2 files changed, 9 insertions(+), 13 deletions(-)

diff --git a/pkgs/servers/mir/common.nix b/pkgs/servers/mir/common.nix
index abe64a6559d2..331f839fbf4e 100644
--- a/pkgs/servers/mir/common.nix
+++ b/pkgs/servers/mir/common.nix
@@ -312,9 +312,14 @@ stdenv.mkDerivation (
       ]
       ++ lib.optionals (lib.strings.versionOlder version "2.17.0") [ "mircookie" ]
       ++ lib.optionals (lib.strings.versionAtLeast version "2.17.0") [
-        "mircommon-internal"
         "mirserver-internal"
       ]
+      ++
+        lib.optionals
+          (lib.strings.versionAtLeast version "2.17.0" && lib.strings.versionOlder version "2.26.0")
+          [
+            "mircommon-internal"
+          ]
       ++ lib.optionals (lib.strings.versionOlder version "2.25.0") [
         "mir-renderer-gl-dev"
         "mirrenderer"
diff --git a/pkgs/servers/mir/default.nix b/pkgs/servers/mir/default.nix
index fd220dbc6e41..8ab58ac56eb2 100644
--- a/pkgs/servers/mir/default.nix
+++ b/pkgs/servers/mir/default.nix
@@ -5,18 +5,9 @@ let
 in
 {
   mir = common {
-    version = "2.25.2";
-    hash = "sha256-+nahWuAcGWgxBM6/a2HWwDw5DkQpUt5i/CEGzTLwNQw=";
-    cargoHash = "sha256-fVD+RGU/2UGVihIktKg2+eDWmlWomDOAcrY6k2XwF1c=";
-    patches = [
-      # Fix leftover boost_system references when linking miracle-wm (library no longer exists)
-      # https://github.com/canonical/mir/pull/4721
-      (fetchpatch {
-        name = "mir-tests-mirtest.pc.in-Drop-remaining-references-to-boost_system.patch";
-        url = "https://github.com/canonical/mir/commit/14d396ecef4611e9182d78890a2d908439478799.patch";
-        hash = "sha256-IpX/7lkuYwoITzOz/gF5q7TAFUg4YH0IY2fWkorIEiM=";
-      })
-    ];
+    version = "2.26.0";
+    hash = "sha256-gADqNNkaYj8KQ67wWzUWT4LuTQh1S+w/qLhVDKdBH4Q=";
+    cargoHash = "sha256-bG2p5Gz34yQJLI1Wuejq6o+jXLn6O2eZE1XGddvxkV4=";
   };
 
   mir_2_15 = common {
