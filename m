From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libmodplug: use the configured includedir in pc file
Date: Sun, 15 Feb 2026 19:37:52 +0000
Message-ID: <490803.patch.c9821d8e128a@nixpkgs.nixlore.dev>
In-Reply-To: <490803@nixpkgs.nixlore.dev>
References: <490803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490803/commits/c9821d8e128ab7433a95e779afd6f06ef1a84f33
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This should make no difference at the moment because pc file is patched
in the fixup phase by the global hook which I'm intending to remove.

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/li/libmodplug/package.nix | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libmodplug/package.nix b/pkgs/by-name/li/libmodplug/package.nix
index f8ee283758bc..5c7a2279dc99 100644
--- a/pkgs/by-name/li/libmodplug/package.nix
+++ b/pkgs/by-name/li/libmodplug/package.nix
@@ -14,10 +14,15 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "1pnri98a603xk47smnxr551svbmgbzcw018mq1k6srbrq6kaaz25";
   };
 
-  # Unfortunately, upstream appears inactive and the patches from the fork don’t apply cleanly.
-  # Modify `src/fastmix.cpp` to remove usage of the register storage class, which is
-  # not allowed in C++17 and is an error in clang 16.
-  prePatch = "substituteInPlace src/fastmix.cpp --replace 'register ' ''";
+  postPatch = ''
+    # Unfortunately, upstream appears inactive and the patches from the fork don’t apply cleanly.
+    # Modify `src/fastmix.cpp` to remove usage of the register storage class, which is
+    # not allowed in C++17 and is an error in clang 16.
+    substituteInPlace src/fastmix.cpp --replace-fail 'register ' ""
+
+    substituteInPlace libmodplug.pc.in \
+      --replace-fail 'includedir=''${prefix}/include' 'includedir=@includedir@'
+  '';
 
   outputs = [
     "out"
