From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arduino-core: fix eval on unsupported systems
Date: Fri, 28 Aug 2026 08:53:40 +0000
Message-ID: <557312.patch.0d4cb29cf3bf@nixpkgs.nixlore.dev>
In-Reply-To: <557312@nixpkgs.nixlore.dev>
References: <557312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557312/commits/0d4cb29cf3bf7ca4dc6f07a71aa51ab6af62f31e
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arduino-core-unwrapped/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
index 56054899cba4..bf5592a1b77c 100644
--- a/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
+++ b/pkgs/by-name/ar/arduino-core-unwrapped/package.nix
@@ -289,7 +289,13 @@ stdenv.mkDerivation rec {
       binaryBytecode
       binaryNativeCode
     ];
-    platforms = lib.platforms.linux;
+    platforms = [
+      "i686-linux"
+      "x86_64-linux"
+      "aarch64-linux"
+      "armv6l-linux"
+      "armv7l-linux"
+    ];
     maintainers = with lib.maintainers; [
       antono
       auntie
