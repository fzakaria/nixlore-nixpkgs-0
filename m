From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] squeekboard: Use non-fragile patch
Date: Sun, 29 Nov 2026 14:51:00 +0000
Message-ID: <595068.patch.9c5a6963e6c6@nixpkgs.nixlore.dev>
In-Reply-To: <595068@nixpkgs.nixlore.dev>
References: <595068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595068/commits/9c5a6963e6c685c670bdd09cec4e45209814674b
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should not break with every rust update like the previous patches
---
 pkgs/by-name/sq/squeekboard/package.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/sq/squeekboard/package.nix b/pkgs/by-name/sq/squeekboard/package.nix
index 6c73f6f49489..522d3f0e2d77 100644
--- a/pkgs/by-name/sq/squeekboard/package.nix
+++ b/pkgs/by-name/sq/squeekboard/package.nix
@@ -37,15 +37,11 @@ stdenv.mkDerivation rec {
   };
 
   patches = [
-    # Match libc's close() signature, rejected by rustc's invalid_runtime_symbol_definitions lint since 1.98
+    # Close keymap fd with OwnedFd instead of declaring libc close. Fixes build with 1.98,1.99
     # https://gitlab.gnome.org/World/Phosh/squeekboard/-/merge_requests/714
     (fetchpatch {
-      url = "https://gitlab.gnome.org/World/Phosh/squeekboard/-/commit/82c754a92807ffa851defd59dea99bee652a2b2b.patch";
-      hash = "sha256-JmAWpNRkLL08LiDTHHV7le9mrzzBqipDaEhgq772m+M=";
-    })
-    (fetchpatch {
-      url = "https://gitlab.gnome.org/World/Phosh/squeekboard/-/commit/b2904f20c036aab778c789a7465095642545d606.patch";
-      hash = "sha256-P77c7IRrUsFSpwLg0MF+WN/Od4X08UuZ2y2lvcTRwtQ=";
+      url = "https://gitlab.gnome.org/World/Phosh/squeekboard/-/commit/f2edf8b28a86b7a34a012da70fee727e77f6d964.patch";
+      hash = "sha256-g1Vo2EbGiPDo+/a8d5NIDMecTNMfPBMKHwYjVTdN4t0=";
     })
   ];
 
