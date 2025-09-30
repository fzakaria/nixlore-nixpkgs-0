From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] release-cross: add x86_64-cygwin
Date: Tue, 30 Sep 2025 21:31:11 +0000
Message-ID: <447586.patch.a1c6a9244dd4@nixpkgs.nixlore.dev>
In-Reply-To: <447586@nixpkgs.nixlore.dev>
References: <447586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447586/commits/a1c6a9244dd489139452d14666e4cc984c54da1f
X-GitHub-Login: PowerUser64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-cross.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index ec753700a532..c40423412adc 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -112,6 +112,10 @@ let
     windows.pthreads = nativePlatforms;
   };
 
+  cygwinCommon = {
+    hello = nativePlatforms;
+  };
+
   wasiCommon = {
     gmp = nativePlatforms;
     boehmgc = nativePlatforms;
@@ -206,6 +210,8 @@ in
   # Test some cross builds on 64 bit mingw-w64
   crossMingwW64 = mapTestOnCross systems.examples.mingwW64 windowsCommon;
 
+  x86_64-cygwin = mapTestOnCross systems.examples.x86_64-cygwin cygwinCommon;
+
   # Linux on mipsel
   fuloongminipc = mapTestOnCross systems.examples.fuloongminipc linuxCommon;
   ben-nanonote = mapTestOnCross systems.examples.ben-nanonote linuxCommon;
