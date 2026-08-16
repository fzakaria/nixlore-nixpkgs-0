From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] zenoh-cpp: 1.9.0 -> 1.10.0
Date: Sun, 16 Aug 2026 20:18:10 +0000
Message-ID: <553427.patch.ab77d1de0e29@nixpkgs.nixlore.dev>
In-Reply-To: <553427@nixpkgs.nixlore.dev>
References: <553427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553427/commits/ab77d1de0e298a25a73f12d946e0adf281adec39
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ze/zenoh-cpp/package.nix | 14 ++------------
 1 file changed, 2 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ze/zenoh-cpp/package.nix b/pkgs/by-name/ze/zenoh-cpp/package.nix
index 39dc08446c29..1a64406e28dc 100644
--- a/pkgs/by-name/ze/zenoh-cpp/package.nix
+++ b/pkgs/by-name/ze/zenoh-cpp/package.nix
@@ -2,31 +2,21 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   cmake,
   zenoh-c,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "zenoh-cpp";
-  version = "1.9.0"; # nixpkgs-update: no auto update
+  version = "1.10.0"; # nixpkgs-update: no auto update
 
   src = fetchFromGitHub {
     owner = "eclipse-zenoh";
     repo = "zenoh-cpp";
     tag = finalAttrs.version;
-    hash = "sha256-MwQKTxrQqfoASCRk+vBeS9EHvmh6sqrpqygQVrdGkWw=";
+    hash = "sha256-EX3TSm0gAaRS2mj8o90zKsFvSqv2bgjrCnW4b1cC4JM=";
   };
 
-  patches = [
-    # ref. https://github.com/eclipse-zenoh/zenoh-cpp/pull/790 merged upstream
-    (fetchpatch2 {
-      name = "fix-cmake-exports-and-pc.patch";
-      url = "https://github.com/eclipse-zenoh/zenoh-cpp/commit/a55543277ce93fa3d0871b5b30fb18c04a283db2.patch?full_index=true";
-      hash = "sha256-oaCeLTrQ7veWzpTEKGo4pDmNLKmnBIjBkuX71vRtjoo=";
-    })
-  ];
-
   cmakeFlags = [
     (lib.cmakeBool "ZENOHCXX_ZENOHC" true)
     (lib.cmakeBool "ZENOHCXX_ZENOHPICO" false)
