From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] oxidized: fix ssh support
Date: Sun, 07 Sep 2025 12:52:20 +0000
Message-ID: <440925.patch.d5956536d291@nixpkgs.nixlore.dev>
In-Reply-To: <440925@nixpkgs.nixlore.dev>
References: <440925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440925/commits/d5956536d291903043f5b54a9081fe738f98a0bb
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6f861517a99ef18c3367104919061f6c69abc278)
---
 pkgs/by-name/ox/oxidized/.bundle/config |  1 -
 pkgs/by-name/ox/oxidized/package.nix    | 58 ++++++++++++++++++++++---
 2 files changed, 53 insertions(+), 6 deletions(-)
 delete mode 100644 pkgs/by-name/ox/oxidized/.bundle/config

diff --git a/pkgs/by-name/ox/oxidized/.bundle/config b/pkgs/by-name/ox/oxidized/.bundle/config
deleted file mode 100644
index ccff7eafdc14..000000000000
--- a/pkgs/by-name/ox/oxidized/.bundle/config
+++ /dev/null
@@ -1 +0,0 @@
-BUNDLE_BUILD__RUGGED: --with-ssh
diff --git a/pkgs/by-name/ox/oxidized/package.nix b/pkgs/by-name/ox/oxidized/package.nix
index 9dbfd3502fa9..eb86fece73cc 100644
--- a/pkgs/by-name/ox/oxidized/package.nix
+++ b/pkgs/by-name/ox/oxidized/package.nix
@@ -4,6 +4,16 @@
   bundlerApp,
   bundlerUpdateScript,
   nixosTests,
+  libssh2,
+  pkg-config,
+  openssl,
+  cmake,
+  libgit2,
+  icu,
+  which,
+  file,
+  zlib,
+  libyaml,
 }:
 
 bundlerApp {
@@ -17,17 +27,55 @@ bundlerApp {
     "oxs"
   ];
 
+  gemConfig = {
+    rugged = attrs: {
+      buildInputs = [
+        pkg-config
+        cmake
+      ];
+      nativeBuildInputs = [
+        pkg-config
+        cmake
+      ];
+      propagatedBuildInputs = [
+        libssh2
+        openssl
+        libgit2
+      ];
+
+      dontUseCmakeConfigure = true;
+      buildFlags = [ "--with-ssh" ];
+    };
+
+    charlock_holmes = attrs: {
+      buildInputs = [
+        icu
+        zlib
+      ];
+      nativeBuildInputs = [
+        which
+        pkg-config
+        file
+      ];
+    };
+
+    psych = attrs: {
+      buildInputs = [ libyaml ];
+      nativeBuildInputs = [ pkg-config ];
+    };
+  };
+
   passthru = {
     tests = nixosTests.oxidized;
     updateScript = bundlerUpdateScript "oxidized";
   };
 
-  meta = with lib; {
+  meta = {
     description = "Network device configuration backup tool. It's a RANCID replacement";
     homepage = "https://github.com/ytti/oxidized";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ nicknovitski ];
-    teams = [ teams.wdz ];
-    platforms = platforms.linux;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nicknovitski ];
+    teams = with lib.teams; [ wdz ];
+    platforms = lib.platforms.linux;
   };
 }
