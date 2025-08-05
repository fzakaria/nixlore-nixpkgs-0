From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/9]_fmt=5F11:_add_upstream_patch_for_libc++_=E2=89=A5_2?= =?utf-8?q?1?=
Date: Tue, 05 Aug 2025 17:17:54 +0000
Message-ID: <431227.patch.a612f9a3068f@nixpkgs.nixlore.dev>
In-Reply-To: <431227@nixpkgs.nixlore.dev>
References: <431227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431227/commits/a612f9a3068f256dff84083f11986cb3463ecb3b
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fmt/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index b789956dfe56..ed928af31cb5 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -89,5 +89,12 @@ in
   fmt_11 = generic {
     version = "11.2.0";
     hash = "sha256-sAlU5L/olxQUYcv8euVYWTTB8TrVeQgXLHtXy8IMEnU=";
+    patches = [
+      # Fixes the build with libc++ ≥ 21.
+      (fetchpatch {
+        url = "https://github.com/fmtlib/fmt/commit/3cabf3757b6bc00330b55975317b2c145e4c689d.patch";
+        hash = "sha256-SJFzNNC0Bt2aEQJlHGc0nv9KOpPQ+TgDX5iuFMUs9tk=";
+      })
+    ];
   };
 }
