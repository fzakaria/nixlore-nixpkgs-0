From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] convimg: fix build with recent glibc
Date: Tue, 17 Nov 2026 09:02:14 +0000
Message-ID: <589411.patch.546ecd3d46b5@nixpkgs.nixlore.dev>
In-Reply-To: <589411@nixpkgs.nixlore.dev>
References: <589411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589411/commits/546ecd3d46b54022b74cf352b75bf40ee920faca
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convimg/package.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/convimg/package.nix b/pkgs/by-name/co/convimg/package.nix
index f148bfc9d3d0..d18c13667b10 100644
--- a/pkgs/by-name/co/convimg/package.nix
+++ b/pkgs/by-name/co/convimg/package.nix
@@ -16,6 +16,13 @@ stdenv.mkDerivation (finalAttrs: {
     fetchSubmodules = true;
   };
 
+  postPatch = ''
+    # As of 2026-11-17, no upstream fix for tinycthread.h colliding with glibc's once_flag/call_once
+    substituteInPlace src/deps/tinycthread/source/tinycthread.h \
+      --replace-fail "#define once_flag pthread_once_t" "" \
+      --replace-fail "#define call_once(flag,func) pthread_once(flag,func)" ""
+  '';
+
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
 
   checkPhase = ''
@@ -42,6 +49,5 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = [ ];
     platforms = lib.platforms.linux;
     mainProgram = "convimg";
-    broken = true;
   };
 })
