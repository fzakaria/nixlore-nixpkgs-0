From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] screen: 5.0.1 -> 5.0.2
Date: Sun, 12 Jul 2026 17:04:50 +0000
Message-ID: <541110.patch.0d67c99f8860@nixpkgs.nixlore.dev>
In-Reply-To: <541110@nixpkgs.nixlore.dev>
References: <541110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541110/commits/0d67c99f886080b3c698d491dfeef6d4bf4beab7
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/screen/package.nix | 32 ++----------------------------
 1 file changed, 2 insertions(+), 30 deletions(-)

diff --git a/pkgs/by-name/sc/screen/package.nix b/pkgs/by-name/sc/screen/package.nix
index 8d77c5e6eac8..afc2a0278ea2 100644
--- a/pkgs/by-name/sc/screen/package.nix
+++ b/pkgs/by-name/sc/screen/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   autoreconfHook,
   texinfo,
   ncurses,
@@ -12,40 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "screen";
-  version = "5.0.1";
+  version = "5.0.2";
 
   src = fetchurl {
     url = "mirror://gnu/screen/screen-${finalAttrs.version}.tar.gz";
-    hash = "sha256-La429Ns3n/zRS2kVlrpuwYrDqeIrxHrCOXiatYQJhp0=";
+    hash = "sha256-yposfiQJGbx6wSEkWTrkUpu0619zSdiFeCm34/CzszI=";
   };
 
-  patches = [
-    (fetchpatch {
-      url = "https://file.savannah.gnu.org/file/0001-test-fix-unit-tests.patch?file_id=57558";
-      stripLen = 1;
-      hash = "sha256-q3jQQrzweLf2T/V5X9iL4ZZK342QEXLG5fZTaMOB4tY=";
-    })
-    # Following 3 commits fix screen.info file issues
-    (fetchpatch {
-      name = "screen.info-1st.patch";
-      url = "https://cgit.git.savannah.gnu.org/cgit/screen.git/patch/?id=7333452aa52d61a170b1fc199869ea6059849058";
-      stripLen = 1;
-      hash = "sha256-fYkljMNefDJtf+uA9qPotQEOxwhlQj0nZfTszhl/oik=";
-    })
-    (fetchpatch {
-      name = "screen.info-2nd.patch";
-      url = "https://cgit.git.savannah.gnu.org/cgit/screen.git/patch/?id=6790fb8e1931783646c07a364657fadb5c9d1e63";
-      stripLen = 1;
-      hash = "sha256-+fRPfCbJKYUW/ZE6C63xB2WEtTv6KPi8waXLt9N+AuU=";
-    })
-    (fetchpatch {
-      name = "screen.info-3rd.patch";
-      url = "https://cgit.git.savannah.gnu.org/cgit/screen.git/patch/?id=94c3e1fd81826ce3b677d49f7a452e6fe77ed63b";
-      stripLen = 1;
-      hash = "sha256-Wq4Bx5wCqsOWtrfUON5wTuhpBH8JxyoOiHHfDT2CsHw=";
-    })
-  ];
-
   configureFlags = [
     "--enable-telnet"
     "--enable-pam"
