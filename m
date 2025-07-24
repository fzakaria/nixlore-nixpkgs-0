From: "qubitnano" <146656568+qubitnano@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mongodb-6_0: drop
Date: Thu, 24 Jul 2025 01:33:31 +0000
Message-ID: <427931.patch.6d8da589c386@nixpkgs.nixlore.dev>
In-Reply-To: <427931@nixpkgs.nixlore.dev>
References: <427931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427931/commits/6d8da589c38611c8a1d9e73f007c499bd2d5f7ef
X-GitHub-Login: qubitnano
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.mongodb.com/legal/support-policy/lifecycles

mongodb-6_0 is end of life on 2025-07-31
---
 doc/release-notes/rl-2511.section.md          |  2 +
 pkgs/servers/nosql/mongodb/6.0.nix            | 39 -------------------
 .../nosql/mongodb/fix-gcc-13-ctype-6_0.patch  | 12 ------
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  5 ---
 5 files changed, 3 insertions(+), 56 deletions(-)
 delete mode 100644 pkgs/servers/nosql/mongodb/6.0.nix
 delete mode 100644 pkgs/servers/nosql/mongodb/fix-gcc-13-ctype-6_0.patch

diff --git a/doc/release-notes/rl-2511.section.md b/doc/release-notes/rl-2511.section.md
index 123b11f4717b..a57f0ed106a1 100644
--- a/doc/release-notes/rl-2511.section.md
+++ b/doc/release-notes/rl-2511.section.md
@@ -37,6 +37,8 @@
 
 - `lima` package now only includes the guest agent for the host's architecture by default. If your guest VM's architecture differs from your Lima host's, you'll need to enable the `lima-additional-guestagents` package by setting `withAdditionalGuestAgents = true` when overriding lima with this input.
 
+- `mongodb-6_0` was removed as it is end of life as of 2025-07-31.
+
 - `vmware-horizon-client` was renamed to `omnissa-horizon-client`, following [VMware's sale of their end-user business to Omnissa](https://www.omnissa.com/insights/introducing-omnissa-the-former-vmware-end-user-computing-business/). The binary has been renamed from `vmware-view` to `horizon-client`.
 
 - `neovimUtils.makeNeovimConfig` now uses `customLuaRC` parameter instead of accepting `luaRcContent`. The old usage is deprecated but still works with a warning.
diff --git a/pkgs/servers/nosql/mongodb/6.0.nix b/pkgs/servers/nosql/mongodb/6.0.nix
deleted file mode 100644
index 5bd6cf943af8..000000000000
--- a/pkgs/servers/nosql/mongodb/6.0.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  stdenv,
-  callPackage,
-  fetchpatch,
-  sasl,
-  boost,
-  cctools,
-  avxSupport ? stdenv.hostPlatform.avxSupport,
-}:
-
-let
-  buildMongoDB = callPackage ./mongodb.nix {
-    inherit
-      sasl
-      boost
-      cctools
-      stdenv
-      ;
-  };
-in
-buildMongoDB {
-  inherit avxSupport;
-  version = "6.0.24";
-  sha256 = "sha256-5Ip7uulbdb1rTzDWkPQjra035hA01bltPfvqnTm3tDw=";
-  patches = [
-    # Patches a bug that it couldn't build MongoDB 6.0 on gcc 13 because a include in ctype.h was missing
-    ./fix-gcc-13-ctype-6_0.patch
-
-    (fetchpatch {
-      name = "mongodb-6.1.0-rc-more-specific-cache-alignment-types.patch";
-      url = "https://github.com/mongodb/mongo/commit/5435f9585f857f6145beaf6d31daf336453ba86f.patch";
-      sha256 = "sha256-gWlE2b/NyGe2243iNCXzjcERIY8/4ZWI4Gjh5SF0tYA=";
-    })
-
-    # Fix building with python 3.12 since the imp module was removed
-    ./mongodb-python312.patch
-  ];
-  # passthru.tests = { inherit (nixosTests) mongodb; }; # currently tests mongodb-7_0
-}
diff --git a/pkgs/servers/nosql/mongodb/fix-gcc-13-ctype-6_0.patch b/pkgs/servers/nosql/mongodb/fix-gcc-13-ctype-6_0.patch
deleted file mode 100644
index 5473997e56c9..000000000000
--- a/pkgs/servers/nosql/mongodb/fix-gcc-13-ctype-6_0.patch
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/src/mongo/util/ctype.h b/src/mongo/util/ctype.h
-index a3880e2..78ee57e 100644
---- a/src/mongo/util/ctype.h
-+++ b/src/mongo/util/ctype.h
-@@ -67,6 +67,7 @@
- #pragma once
-
- #include <array>
-+#include <cstdint>
-
- namespace mongo::ctype {
- namespace detail {
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index c95c989ffdae..2e920a582482 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1319,6 +1319,7 @@ mapAliases {
   monero = throw "'monero' has been renamed to/replaced by 'monero-cli'"; # Converted to throw 2024-10-17
   mongodb-4_4 = throw "mongodb-4_4 has been removed, it's end of life since April 2024"; # Added 2024-04-11
   mongodb-5_0 = throw "mongodb-5_0 has been removed, it's end of life since October 2024"; # Added 2024-10-01
+  mongodb-6_0 = throw "mongodb-6_0 has been removed, it's end of life since July 2025"; # Added 2025-07-23
   moz-phab = mozphab; # Added 2022-08-09
   mp3info = throw "'mp3info' has been removed due to lack of maintenance upstream. Consider using 'eartag' or 'tagger' instead"; # Added 2024-09-14
   mp3splt = throw "'mp3splt' has been removed due to lack of maintenance upstream."; # Added 2025-05-17
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 57dc2156916a..905955c83c55 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10512,11 +10512,6 @@ with pkgs;
 
   mongodb = hiPrio mongodb-7_0;
 
-  mongodb-6_0 = callPackage ../servers/nosql/mongodb/6.0.nix {
-    sasl = cyrus_sasl;
-    boost = boost178.override { enableShared = false; };
-  };
-
   mongodb-7_0 = callPackage ../servers/nosql/mongodb/7.0.nix {
     sasl = cyrus_sasl;
     boost = boost179.override { enableShared = false; };
