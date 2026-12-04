From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/12] lib/systems/examples: add ARM64EC MinGW
Date: Fri, 04 Dec 2026 15:37:12 +0000
Message-ID: <597544.patch.1069d46cf42b@nixpkgs.nixlore.dev>
In-Reply-To: <597544@nixpkgs.nixlore.dev>
References: <597544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597544/commits/1069d46cf42be365649e2d2bf68b2f7382d7fcea
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/systems/examples.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 1e6b56c90211..b636f00ecfbf 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -359,6 +359,12 @@ rec {
     useLLVM = true;
   };
 
+  # mingw-w64 with ucrt for ARM64EC. Default compiler is LLVM. GCC does not support ARM64EC.
+  mingw-ucrt-arm64ec = {
+    config = "arm64ec-w64-mingw32";
+    libc = "ucrt";
+  };
+
   # mingw-w64 with ucrt for Aarch64, default compiler (which is LLVM
   # see ./default.nix).
   mingw-ucrt-aarch64 = {
