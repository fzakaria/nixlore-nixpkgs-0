From: "thedb" <thedb11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] windows.sdk: fix 'fetchWinSdk' by adding the package 'cacert' to nativeBuildInputs
Date: Sat, 29 Aug 2026 11:04:44 +0000
Message-ID: <557668.patch.e0151549dba3@nixpkgs.nixlore.dev>
In-Reply-To: <557668@nixpkgs.nixlore.dev>
References: <557668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557668/commits/e0151549dba328f2c6ad8f3e81e6f5cebbfb8040
X-GitHub-Login: swagtop
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/windows/msvcSdk/fetchWinSdk.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/os-specific/windows/msvcSdk/fetchWinSdk.nix b/pkgs/os-specific/windows/msvcSdk/fetchWinSdk.nix
index 3c498df81b74..597fb7f595e2 100644
--- a/pkgs/os-specific/windows/msvcSdk/fetchWinSdk.nix
+++ b/pkgs/os-specific/windows/msvcSdk/fetchWinSdk.nix
@@ -3,6 +3,7 @@
   config,
   stdenvNoCC,
   xwin,
+  cacert,
 }:
 let
   host = stdenvNoCC.hostPlatform;
@@ -45,7 +46,10 @@ lib.extendMkDerivation {
 
       strictDeps = true;
 
-      nativeBuildInputs = [ xwin ];
+      nativeBuildInputs = [
+        xwin
+        cacert
+      ];
 
       outputHashAlgo = "sha256";
       outputHashMode = "recursive";
