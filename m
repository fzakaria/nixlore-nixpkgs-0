From: "lonnetkirisame" <szfsy06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] kdePackages.kglobalaccel, kwallet: replace string flags with cmakeBool for better readability
Date: Sat, 17 Jan 2026 13:11:04 +0000
Message-ID: <481022.patch.73b2ca516043@nixpkgs.nixlore.dev>
In-Reply-To: <481022@nixpkgs.nixlore.dev>
References: <481022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481022/commits/73b2ca5160432e4bd25cff13c6c3dc5a70ff639c
X-GitHub-Login: KirisameLonnet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kglobalaccel/default.nix | 4 ++--
 pkgs/kde/frameworks/kwallet/default.nix      | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/kde/frameworks/kglobalaccel/default.nix b/pkgs/kde/frameworks/kglobalaccel/default.nix
index 802f431ebbdf..027fe08397d3 100644
--- a/pkgs/kde/frameworks/kglobalaccel/default.nix
+++ b/pkgs/kde/frameworks/kglobalaccel/default.nix
@@ -10,8 +10,8 @@ mkKdeDerivation {
   extraNativeBuildInputs = [ qttools ];
 
   extraCmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DKF_IGNORE_PLATFORM_CHECK=ON"
-    "-DWITH_X11=OFF"
+    (lib.cmakeBool "KF_IGNORE_PLATFORM_CHECK" true)
+    (lib.cmakeBool "WITH_X11" false)
   ];
 
   env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
diff --git a/pkgs/kde/frameworks/kwallet/default.nix b/pkgs/kde/frameworks/kwallet/default.nix
index bd4019eed16f..13aeb0d883f3 100644
--- a/pkgs/kde/frameworks/kwallet/default.nix
+++ b/pkgs/kde/frameworks/kwallet/default.nix
@@ -25,6 +25,6 @@ mkKdeDerivation {
   ];
 
   extraCmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-DBUILD_KWALLET_QUERY=OFF"
+    (lib.cmakeBool "BUILD_KWALLET_QUERY" false)
   ];
 }
