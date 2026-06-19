From: "Michael Wang" <michael_wzq@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] libultrahdr: fix tests on big-endian https://github.com/google/libultrahdr/pull/396
Date: Fri, 19 Jun 2026 03:13:05 +0000
Message-ID: <533168.patch.1bdde03f71cf@nixpkgs.nixlore.dev>
In-Reply-To: <533168@nixpkgs.nixlore.dev>
References: <533168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533168/commits/1bdde03f71cfc428d5ff7324cfb8be06076e2471
X-GitHub-Login: zwang20
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libultrahdr/package.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/by-name/li/libultrahdr/package.nix b/pkgs/by-name/li/libultrahdr/package.nix
index f63521ee4742..c4328f72fcfb 100644
--- a/pkgs/by-name/li/libultrahdr/package.nix
+++ b/pkgs/by-name/li/libultrahdr/package.nix
@@ -47,6 +47,13 @@ stdenv.mkDerivation (finalAttrs: {
     # Based on https://github.com/google/libultrahdr/pull/383
     # modified to target 1.4.0 instead of main
     ./remove-platform-and-detection-logic.patch
+
+    # fix tests on big-endian
+    # https://github.com/google/libultrahdr/pull/396
+    (fetchpatch {
+      url = "https://github.com/google/libultrahdr/commit/13a058f452d846e43d4691f6885eeeaa8b0ea8d0.patch";
+      hash = "sha256-2ZVvBMz8wQLEThuXdRJbbx5m2ouRZpxVWoH88RLmit4=";
+    })
   ];
 
   # CMake incorrect absolute include/lib paths: https://github.com/NixOS/nixpkgs/issues/144170
