From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] umurmur: 0.3.0 -> 0.3.1
Date: Sun, 31 Aug 2025 08:15:19 +0000
Message-ID: <438828.patch.3a77ce578757@nixpkgs.nixlore.dev>
In-Reply-To: <438828@nixpkgs.nixlore.dev>
References: <438828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438828/commits/3a77ce578757636bd67a5c8ad275cea3e3e18e7e
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/umurmur/umurmur/compare/v0.3.0...v0.3.1
---
 pkgs/by-name/um/umurmur/package.nix | 14 +++-----------
 1 file changed, 3 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/um/umurmur/package.nix b/pkgs/by-name/um/umurmur/package.nix
index 0c4ee7e9bbba..daf7fee9d33d 100644
--- a/pkgs/by-name/um/umurmur/package.nix
+++ b/pkgs/by-name/um/umurmur/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation rec {
   pname = "umurmur";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "umurmur";
     repo = "umurmur";
-    rev = version;
-    sha256 = "sha256-q5k1Lv+/Kz602QFcdb/FoWWaH9peAQIf7u1NTCWKTBM=";
+    tag = "v${version}";
+    hash = "sha256-pJRGyfG5y5wdB+zoWiJ1+2O1L3TThC6IairVDlE76tA=";
   };
 
   nativeBuildInputs = [ autoreconfHook ];
@@ -28,14 +28,6 @@ stdenv.mkDerivation rec {
     libconfig
   ];
 
-  patches = [
-    # https://github.com/umurmur/umurmur/issues/175
-    (fetchpatch {
-      url = "https://github.com/umurmur/umurmur/commit/2c7353eaabb88544affc0b0d32d2611994169159.patch";
-      hash = "sha256-Ws4Eqb6yI5Vnwfeu869hDtisi8NcobEK6dC7RWnWSJA=";
-    })
-  ];
-
   configureFlags = [
     "--with-ssl=openssl"
     "--enable-shmapi"
