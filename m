From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] lib/systems/examples: add i686 MinGW LLVM (needed to build Wine)
Date: Fri, 04 Dec 2026 15:37:13 +0000
Message-ID: <597544.patch.bf88bafd5a24@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544/commits/bf88bafd5a2408ddbe1de50eaeff5e1f42d07235
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index b636f00ecfbf..068628483346 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -345,6 +345,13 @@ rec {
     libc = "msvcrt"; # This distinguishes the mingw (non posix) toolchain
   };
 
+  # mingw-w64 with UCRT i686, LLVM
+  mingw-ucrt-i686-llvm = {
+    config = "i686-w64-mingw32";
+    libc = "ucrt";
+    useLLVM = true;
+  };
+
   # mingw-w64 with UCRT for x86_64, default compiler
   mingw-ucrt-x86_64 = {
     config = "x86_64-w64-mingw32";
