From: "Pascal Jungblut" <mail@pascalj.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] fmt_11: remove version
Date: Thu, 16 Apr 2026 19:11:16 +0000
Message-ID: <510690.patch.f5919216322b@nixpkgs.nixlore.dev>
In-Reply-To: <510690@nixpkgs.nixlore.dev>
References: <510690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510690/commits/f5919216322bebe95cfd0cda4289cf8edc28e1e6
X-GitHub-Login: pascalj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fmt/default.nix | 12 ------------
 pkgs/top-level/all-packages.nix            |  1 -
 2 files changed, 13 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 3b9a89e670f4..238bf5f14159 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -86,18 +86,6 @@ in
     hash = "sha256-pEltGLAHLZ3xypD/Ur4dWPWJ9BGVXwqQyKcDWVmC3co=";
   };
 
-  fmt_11 = generic {
-    version = "11.2.0";
-    hash = "sha256-sAlU5L/olxQUYcv8euVYWTTB8TrVeQgXLHtXy8IMEnU=";
-    patches = [
-      # Fixes the build with libc++ ≥ 21.
-      (fetchpatch {
-        url = "https://github.com/fmtlib/fmt/commit/3cabf3757b6bc00330b55975317b2c145e4c689d.patch";
-        hash = "sha256-SJFzNNC0Bt2aEQJlHGc0nv9KOpPQ+TgDX5iuFMUs9tk=";
-      })
-    ];
-  };
-
   fmt_12 = generic {
     version = "12.1.0";
     hash = "sha256-ZmI1Dv0ZabPlxa02OpERI47jp7zFfjpeWCy1WyuPYZ0=";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1a09c77b2e54..6d68eb12d8ab 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6262,7 +6262,6 @@ with pkgs;
   inherit (callPackages ../development/libraries/fmt { })
     fmt_9
     fmt_10
-    fmt_11
     fmt_12
     ;
 
