From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] kdePackages: Frameworks 6.23 -> 6.24
Date: Sat, 14 Mar 2026 08:36:02 +0000
Message-ID: <499779.patch.aae3cef6ab0b@nixpkgs.nixlore.dev>
In-Reply-To: <499779@nixpkgs.nixlore.dev>
References: <499779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499779/commits/aae3cef6ab0bb79c26a5515d08b717af44d9792f
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/frameworks/kholidays/default.nix  |   9 +-
 pkgs/kde/frameworks/purpose/default.nix    |   4 +-
 pkgs/kde/generated/sources/frameworks.json | 432 ++++++++++-----------
 3 files changed, 226 insertions(+), 219 deletions(-)

diff --git a/pkgs/kde/frameworks/kholidays/default.nix b/pkgs/kde/frameworks/kholidays/default.nix
index 966ca350c6fd..08764c003336 100644
--- a/pkgs/kde/frameworks/kholidays/default.nix
+++ b/pkgs/kde/frameworks/kholidays/default.nix
@@ -2,10 +2,17 @@
   mkKdeDerivation,
   qttools,
   qtdeclarative,
+  bison,
+  flex,
 }:
 mkKdeDerivation {
   pname = "kholidays";
 
-  extraNativeBuildInputs = [ qttools ];
+  extraNativeBuildInputs = [
+    qttools
+
+    bison
+    flex
+  ];
   extraBuildInputs = [ qtdeclarative ];
 }
diff --git a/pkgs/kde/frameworks/purpose/default.nix b/pkgs/kde/frameworks/purpose/default.nix
index a515728a3af4..5b6b25d99c2f 100644
--- a/pkgs/kde/frameworks/purpose/default.nix
+++ b/pkgs/kde/frameworks/purpose/default.nix
@@ -1,7 +1,7 @@
 {
   mkKdeDerivation,
   qtdeclarative,
-  kaccounts-integration,
+  kcmutils,
   kdeclarative,
   prison,
 }:
@@ -10,7 +10,7 @@ mkKdeDerivation {
 
   extraBuildInputs = [ qtdeclarative ];
   extraPropagatedBuildInputs = [
-    kaccounts-integration
+    kcmutils
     kdeclarative
     prison
   ];
diff --git a/pkgs/kde/generated/sources/frameworks.json b/pkgs/kde/generated/sources/frameworks.json
index b9b2b1d48f9c..c83c705f5c3c 100644
--- a/pkgs/kde/generated/sources/frameworks.json
+++ b/pkgs/kde/generated/sources/frameworks.json
@@ -1,362 +1,362 @@
 {
   "attica": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/attica-6.23.0.tar.xz",
-    "hash": "sha256-1vhe3iP9n8qmgkRKKKhboRfN7puBcGta1q1kSvio81c="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/attica-6.24.0.tar.xz",
+    "hash": "sha256-Z+p3FI+6CTv9vZEE4/CbmVrvw0sLbDS8MaluY7EQq8s="
   },
   "baloo": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/baloo-6.23.0.tar.xz",
-    "hash": "sha256-Yc7D6nctCDQhqdlNrC1LnXvRvXSr897Ol98uxkbSARM="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/baloo-6.24.0.tar.xz",
+    "hash": "sha256-H3JnaBe5Y2uAyXGTT7fyxdOW2kdYwzmYq8S5roIZXOQ="
   },
   "bluez-qt": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/bluez-qt-6.23.0.tar.xz",
-    "hash": "sha256-N/TA2K6Ak/i0TWy1BQDHupzlmimAGBzIPoj6fAMGK+8="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/bluez-qt-6.24.0.tar.xz",
+    "hash": "sha256-kHz3fKK/BBfa1JrD6/5RMAECApuTUg3OXPpcNeJeWrM="
   },
   "breeze-icons": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/breeze-icons-6.23.0.tar.xz",
-    "hash": "sha256-8SWR9XFOBT2M7yMu9Bw23EYVFuS4nured8wZR6M93TM="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/breeze-icons-6.24.0.tar.xz",
+    "hash": "sha256-Y9Z9g0so+V9F1T7kWUsbOd5IAkKVcPDjteY6tQmr3os="
   },
   "extra-cmake-modules": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/extra-cmake-modules-6.23.0.tar.xz",
-    "hash": "sha256-26LTR2XQmjpdPpWmS5sYrieLHf7lB8vQqHOpEKEIQZQ="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/extra-cmake-modules-6.24.0.tar.xz",
+    "hash": "sha256-jvP34XZYjgmcAlWdIN30/tBZD5LBaPC8xgp+Y4uh5qM="
   },
   "frameworkintegration": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/frameworkintegration-6.23.0.tar.xz",
-    "hash": "sha256-c0VuEDy46dwohrN24+Z2U7G/Ofi0yxIX17lNaDZPZs0="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/frameworkintegration-6.24.0.tar.xz",
+    "hash": "sha256-qvRz6AAhxj4G327iAKYecSlmZcdwpQRu8pfSCC+nfWU="
   },
   "kapidox": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kapidox-6.23.0.tar.xz",
-    "hash": "sha256-pIRbJGut/YrTA5iiG6WYM8Pls6ruLkMtgZnWZ4Bz49g="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kapidox-6.24.0.tar.xz",
+    "hash": "sha256-qxCpeoHrMKQOWvJPLGg+GjR7OsIqDSN5MGjrQZD7Hm4="
   },
   "karchive": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/karchive-6.23.0.tar.xz",
-    "hash": "sha256-gPfzwyqewHKmUJhfymayDrjxmnsQ/KRKnXrY2KhkW1A="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/karchive-6.24.0.tar.xz",
+    "hash": "sha256-to+qHJAS5Au+1RbYu2viHnQ69ar7AkmoTCmn2f8VDQ0="
   },
   "kauth": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kauth-6.23.0.tar.xz",
-    "hash": "sha256-ZgBpnL/sWibDRqJlBNUFp1gMSqSm4luNR5u7+L/rXpo="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kauth-6.24.0.tar.xz",
+    "hash": "sha256-9ZZmficlJLM2+G3YG5vkh+PXXL7csgeCk/Ubsu5vOEw="
   },
   "kbookmarks": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kbookmarks-6.23.0.tar.xz",
-    "hash": "sha256-GFCGHv1ppRs/QrmBrRex1BQOMqyUGHUBwdtQ9oo+i+I="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kbookmarks-6.24.0.tar.xz",
+    "hash": "sha256-4q2gV8d/WTnnFy0MOs2MhSc7CCOyhpfInLwsziPWjV0="
   },
   "kcalendarcore": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kcalendarcore-6.23.0.tar.xz",
-    "hash": "sha256-TgxhDKsx3pN10fPNhvjSJfn3ENfi5xIZIO89o2nEBks="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kcalendarcore-6.24.0.tar.xz",
+    "hash": "sha256-VxAkY8k6TH2QM/zJn2VYMlZGHZoXRcvrZa+24qT8JFo="
   },
   "kcmutils": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kcmutils-6.23.0.tar.xz",
-    "hash": "sha256-VOz+3AvJHOlfqYuLU+QdKZNVfpmhm5UzlcKl5dxCEPg="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kcmutils-6.24.0.tar.xz",
+    "hash": "sha256-iTNGACtToRvJ3UBTrT2YfSVF+slP44dw9dRAND7o5Yo="
   },
   "kcodecs": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kcodecs-6.23.0.tar.xz",
-    "hash": "sha256-fjOTTmiTXWq+jwypm7QalmIdaL4ia3IadbODNNNVt+8="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kcodecs-6.24.0.tar.xz",
+    "hash": "sha256-UBCjcZROBS9l2U7WlMUrYY1MRohVscd/B4qPYUrv1vc="
   },
   "kcolorscheme": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kcolorscheme-6.23.0.tar.xz",
-    "hash": "sha256-vEtKkoruq0yN9IHn9HVO4kkfM/fXVJ0z+kUrri0sbBw="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kcolorscheme-6.24.0.tar.xz",
+    "hash": "sha256-6cngFV6bgEmthYgElkXJmElLkRRWSEZ93L7xeOMehMU="
   },
   "kcompletion": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kcompletion-6.23.0.tar.xz",
-    "hash": "sha256-rVyDC/W2Pl97eSV2qtcmyCeq0+9uKg01cnvl/qxE4XY="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kcompletion-6.24.0.tar.xz",
+    "hash": "sha256-G9+48ty42lWNchDX8h8FTE8Nk01p6GrtNmdXVd7TcNU="
   },
   "kconfig": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kconfig-6.23.0.tar.xz",
-    "hash": "sha256-bZbWprnmbgJ6FyhMSCYbqB4SYvvTgvzd3CSBB6nKle4="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kconfig-6.24.0.tar.xz",
+    "hash": "sha256-Rc+92EGb0a3lSm9UBQ8kZd52pPkbenArgGkw5vuzZR8="
   },
   "kconfigwidgets": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kconfigwidgets-6.23.0.tar.xz",
-    "hash": "sha256-wSC9n+18skSpCVmFpj+epYsH5qsyKKKxIHauRtR9Jfc="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kconfigwidgets-6.24.0.tar.xz",
+    "hash": "sha256-uvQxSKW9bjDSXA8dpmu6/Uxt9wz4pV31aZ/WdzUnrvA="
   },
   "kcontacts": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kcontacts-6.23.0.tar.xz",
-    "hash": "sha256-nLZu8z0T/B3chQm+SKtWndyySUVJIoXLZ0nvj1bIPOk="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kcontacts-6.24.0.tar.xz",
+    "hash": "sha256-f/xcDmx5ZtR8mW3XeKR9LNG7cRuqS2O+RByUGjNKtIs="
   },
   "kcoreaddons": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kcoreaddons-6.23.0.tar.xz",
-    "hash": "sha256-LQSpLfckVxc11q/LO72QvzECoHHBLjAqmKzj2cScMj0="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kcoreaddons-6.24.0.tar.xz",
+    "hash": "sha256-vC+w2U3oWfbmvHQTYgWE8HKs4Uh+MCxlszmNfGsO/3w="
   },
   "kcrash": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kcrash-6.23.0.tar.xz",
-    "hash": "sha256-jD84/kBmUYx4lJt3kUfoRaBu7cfeqHMNWzpbBRjm3pA="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kcrash-6.24.0.tar.xz",
+    "hash": "sha256-RURCjDyWWH5GNC2vWx8IPdeVDHvJQNe8eSEwBgDvgHQ="
   },
   "kdav": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kdav-6.23.0.tar.xz",
-    "hash": "sha256-l2gcA60ZnxyR/5U11GCvuLkwTLd590JRxgNUS4DDaSY="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kdav-6.24.0.tar.xz",
+    "hash": "sha256-rMVphlVAOg0vvq3yQFIYZipC0iAcQe2zNlEINhVkKRM="
   },
   "kdbusaddons": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kdbusaddons-6.23.0.tar.xz",
-    "hash": "sha256-3FKOuLYgoEf+x2WJhtKZtZHapTr2tGeaCXOj/GldX9I="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kdbusaddons-6.24.0.tar.xz",
+    "hash": "sha256-dpgUMal9/nBr4J+uuPh9sxpMpqIvorvhsVrPIfForRE="
   },
   "kdeclarative": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kdeclarative-6.23.0.tar.xz",
-    "hash": "sha256-BYy9lba44WNQXpI7WGb4e61QhH6gyIbqdgHWy9ACW6I="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kdeclarative-6.24.0.tar.xz",
+    "hash": "sha256-0A1peqjOeloWhk6SvHT1KtsrMAiIHW4StmFVqAsTaRU="
   },
   "kded": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kded-6.23.0.tar.xz",
-    "hash": "sha256-qI+XOD86Ca3visDtj0KCX+SEaz1/gfu5gOaIBGyHT00="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kded-6.24.0.tar.xz",
+    "hash": "sha256-9gmB1AAJYUJcvqvpDw936XksvVQh5VtMIk/bFKqWsqU="
   },
   "kdesu": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kdesu-6.23.0.tar.xz",
-    "hash": "sha256-aZ+9FvorW7mkDVa6Agxx4pJwHGoJMU4BI8BKhuLFyLI="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kdesu-6.24.0.tar.xz",
+    "hash": "sha256-vlrdACxPPZbCYy7Ou/VjPZeS+dE9Yakaaiw0lUCoB9M="
   },
   "kdnssd": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kdnssd-6.23.0.tar.xz",
-    "hash": "sha256-VEA6hEaznR5efTTl/ZMgzm9nEoiDCgAwoMPX7Wv8HXg="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kdnssd-6.24.0.tar.xz",
+    "hash": "sha256-LPv20xYRKhFDa063El91z0zHfJ8XrGNl9f4orI0cyaA="
   },
   "kdoctools": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kdoctools-6.23.0.tar.xz",
-    "hash": "sha256-nnFb1W7zABx+alFIlCd+W8YeJXaWi+E/izwKP6tTb8k="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kdoctools-6.24.0.tar.xz",
+    "hash": "sha256-ruNRxS94OBPGwRSt5SDIV4xXDubcJey9ZMg+PS2WYNQ="
   },
   "kfilemetadata": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kfilemetadata-6.23.0.tar.xz",
-    "hash": "sha256-TpnNjcH9eEWJxbFz8Ha9VlXsopCPthoxy1QE4cf2Sog="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kfilemetadata-6.24.0.tar.xz",
+    "hash": "sha256-Lv3C66z5rx9m9hH+ldd2AjWQ6dz5dSWqk+qtfxqiziM="
   },
   "kglobalaccel": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kglobalaccel-6.23.0.tar.xz",
-    "hash": "sha256-V2AzDorrgVQsRMlMJsEJ90t4V8fGuVPWjTTnB5tt9ww="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kglobalaccel-6.24.0.tar.xz",
+    "hash": "sha256-ncXR9JXpUbVAJxPMYbAWF/WG/cOdvaPvfhLmYam1rwo="
   },
   "kguiaddons": {
-    "version": "6.23.1",
-    "url": "mirror://kde/stable/frameworks/6.23/kguiaddons-6.23.1.tar.xz",
-    "hash": "sha256-ZSnIiUWrIWNU2pdepluYbakm3cgtaJVw3D7eA87a+/o="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kguiaddons-6.24.0.tar.xz",
+    "hash": "sha256-xeRLVnOcvGfhtpVe3JU09YKIygnQL4Xqrlbbg0c5Xq8="
   },
   "kholidays": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kholidays-6.23.0.tar.xz",
-    "hash": "sha256-VMmaymUFxH7tE5fqJZMSpbADylpiK/tOz+AcptdkTnE="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kholidays-6.24.0.tar.xz",
+    "hash": "sha256-lKPE6gA7guAwf/gaZl+Ve7WrmmBD5g+vGirucnUZt74="
   },
   "ki18n": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/ki18n-6.23.0.tar.xz",
-    "hash": "sha256-xJKsXJJY2ExzKt3LOlPb2zuoaRJ3Px1vQZMhhlfjGC8="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/ki18n-6.24.0.tar.xz",
+    "hash": "sha256-dCS2HBUnZMhNTbulGtlgqdeJTmkJ7PqqE+exKVhcC1c="
   },
   "kiconthemes": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kiconthemes-6.23.0.tar.xz",
-    "hash": "sha256-du/8uvhf7zBkvB5RWJNrkBTaqAYEfAo67dx9USypAX4="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kiconthemes-6.24.0.tar.xz",
+    "hash": "sha256-X+4RQayUaTuUtvgOUusm7ZnIGBbGTrUgq/+g4eftWVY="
   },
   "kidletime": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kidletime-6.23.0.tar.xz",
-    "hash": "sha256-TV6QhtJgyVUPHXMtL2SB00UXup9XHy59du2Yh62yyXs="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kidletime-6.24.0.tar.xz",
+    "hash": "sha256-vozgx5GQCh9V6Zc79frvvhcnQEJKyfJUulQVUro8ywY="
   },
   "kimageformats": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kimageformats-6.23.0.tar.xz",
-    "hash": "sha256-ZZA3ng/79NTHVi4MPYH5sEJTO0cBurnA1EMSwprnW14="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kimageformats-6.24.0.tar.xz",
+    "hash": "sha256-fp01hj4iJ+N2I/OQ8OU6IWkxzReSBYLPyCgqQuBPFuI="
   },
   "kio": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kio-6.23.0.tar.xz",
-    "hash": "sha256-Yp5Z8PAHuKGfxtr045pQQ7MPVl7rUBBIEmQiUG0065c="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kio-6.24.0.tar.xz",
+    "hash": "sha256-n74mrjeST5L1WMzcCbVz2zjY8HgoiUBC6j+N3UVo88Q="
   },
   "kirigami": {
-    "version": "6.23.1",
-    "url": "mirror://kde/stable/frameworks/6.23/kirigami-6.23.1.tar.xz",
-    "hash": "sha256-X2E0q0wA50WtWifK7l+5pBedOv8Du5cqzAZ8WX9Z95Y="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kirigami-6.24.0.tar.xz",
+    "hash": "sha256-ezJH3+NJhn1EJEM1vrjVSa1Kj2sxedFzbSMVEt6lsM4="
   },
   "kitemmodels": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kitemmodels-6.23.0.tar.xz",
-    "hash": "sha256-72LfdveYRcIxbmlnQcJykJt6I9gDArznDUAR1scnPsI="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kitemmodels-6.24.0.tar.xz",
+    "hash": "sha256-Zja/R94N8kZKlGkaEJI0Dvuiq8kfswUlO7uQWK+Vlyc="
   },
   "kitemviews": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kitemviews-6.23.0.tar.xz",
-    "hash": "sha256-bGsDr9TX9Fvq4wo3n61GNuEzGO7s7RYfwRCcs6xre14="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kitemviews-6.24.0.tar.xz",
+    "hash": "sha256-x/OLAXcngueJPnMRWjVkCDzp+pFV5nm1vgZH5kghgvo="
   },
   "kjobwidgets": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kjobwidgets-6.23.0.tar.xz",
-    "hash": "sha256-uxlwsHKNyv1jCTX1tlB23VH1yU8htNXbJULKSGlBaww="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kjobwidgets-6.24.0.tar.xz",
+    "hash": "sha256-s8X0Sb8puYOUFXZWYA6HuR92mvxfVHzvUm+t20VPm2E="
   },
   "knewstuff": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/knewstuff-6.23.0.tar.xz",
-    "hash": "sha256-wvS9tx3x9JSs6qztbDTtRburXmlij4KmORm85nXOJZU="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/knewstuff-6.24.0.tar.xz",
+    "hash": "sha256-l1n04VjR9GYDATFEMgFEGy98/xJjiiT2GEva5LCOKgU="
   },
   "knotifications": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/knotifications-6.23.0.tar.xz",
-    "hash": "sha256-IQVcyeOD7Ln4O0bb5kC7OrNNjg6N9xQoqHjHjDnrfW4="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/knotifications-6.24.0.tar.xz",
+    "hash": "sha256-ErsLNKya45uW0YnMCyn1Jq4SqQFNCq03IcrMkUjkKUA="
   },
   "knotifyconfig": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/knotifyconfig-6.23.0.tar.xz",
-    "hash": "sha256-nRmdTkOXl85XNAOTed1rNAWDNi1G4ka3ZiA2S5d6q54="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/knotifyconfig-6.24.0.tar.xz",
+    "hash": "sha256-RuqQfrxqU4iI+zJDS6jN4+irRCPfEd7Wk7y+C24dg7Y="
   },
   "kpackage": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kpackage-6.23.0.tar.xz",
-    "hash": "sha256-zU2knn1zw4Lc8dUYc2fHtiu80EVxLV9Ox2WDYP/Bf7Y="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kpackage-6.24.0.tar.xz",
+    "hash": "sha256-UODDX2GnZPhWh2CUj0AnxRxHZwHj3cUpNgq9eP48wHQ="
   },
   "kparts": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kparts-6.23.0.tar.xz",
-    "hash": "sha256-eZ4UwrQvn3P237NdH6rtYy8UQXHwkKui900EYFubzBI="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kparts-6.24.0.tar.xz",
+    "hash": "sha256-tKC3IWfg93l0qv6TMFwY3MmcDmbB8v1Wo+RNeOcvVOc="
   },
   "kpeople": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kpeople-6.23.0.tar.xz",
-    "hash": "sha256-mGH3WJ7y2+RodZ2btdtS5ZuvYQif97x+yEfTYp0Erjg="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kpeople-6.24.0.tar.xz",
+    "hash": "sha256-0+JndT62TDu7qOSvSkUDaV7mLQFbMMLa0aHxNDiQ/qQ="
   },
   "kplotting": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kplotting-6.23.0.tar.xz",
-    "hash": "sha256-G3fxWwjo6XQalqS9ktZZWt6Jk2NUhReRn4CrwdIFJyo="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kplotting-6.24.0.tar.xz",
+    "hash": "sha256-OYzqXaX7W1Bes0WC7Fwxir7HW4xAr5i1D3z5ttig/s8="
   },
   "kpty": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kpty-6.23.0.tar.xz",
-    "hash": "sha256-oSGOtrnMUvJtHkeSP4RY18ZxLc7XWYYDca0zAoWluVE="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kpty-6.24.0.tar.xz",
+    "hash": "sha256-J6/xT4IRqIcwCP1SiZhydSPZi7XVAY9IoFCe9Xkrgxk="
   },
   "kquickcharts": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kquickcharts-6.23.0.tar.xz",
-    "hash": "sha256-90SCk/BWWU8evjI6ejrQ6GEDrlJgl+FY2rY/uTL9rj4="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kquickcharts-6.24.0.tar.xz",
+    "hash": "sha256-O0oUqBl+LCJdxHF5ccxibJ+bBgbGEry3QPgO+ba9Gqs="
   },
   "krunner": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/krunner-6.23.0.tar.xz",
-    "hash": "sha256-oC2zDvjJh7rmf0Uo78iRdHPgtSFrkVQaK3QYao/mdE8="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/krunner-6.24.0.tar.xz",
+    "hash": "sha256-V3XXKSoxwMozmzhcGPNxb9pUhjF0I8U4CaENgAj/jk0="
   },
   "kservice": {
-    "version": "6.23.1",
-    "url": "mirror://kde/stable/frameworks/6.23/kservice-6.23.1.tar.xz",
-    "hash": "sha256-BRraRQrjNIQPbjb9gXKVk95qnXFSNy+sd7LXwCtYPc0="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kservice-6.24.0.tar.xz",
+    "hash": "sha256-97Pl+rUpSdFsD86Wr8Wq6xzJS0dTbgJNWAdQ/7FzlyM="
   },
   "kstatusnotifieritem": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kstatusnotifieritem-6.23.0.tar.xz",
-    "hash": "sha256-pyJUSN2WV4o0P8nDq1QJ08fAvOBGZYJcyxAnPv9Bmt4="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kstatusnotifieritem-6.24.0.tar.xz",
+    "hash": "sha256-92x33MJ6YABzMDKabWxgKYwR3d26gvcQqQcV7IH4hv8="
   },
   "ksvg": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/ksvg-6.23.0.tar.xz",
-    "hash": "sha256-ROMC/Ynuu2GFOITZANQ2vE4JMih6EX5p07zgqpdjIy4="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/ksvg-6.24.0.tar.xz",
+    "hash": "sha256-xNYfa7TGFFLoPeBCf0RM3sKW2HMz9sdnb7fa4JSA9NI="
   },
   "ktexteditor": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/ktexteditor-6.23.0.tar.xz",
-    "hash": "sha256-aZkF5conoQ4+rU0Vga07NipyfD+rcVWipvj07qLWekE="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/ktexteditor-6.24.0.tar.xz",
+    "hash": "sha256-/XA8d3cSrQ4gqEn4N8OteIDrgsG+tQGWYIyzJjc/eOM="
   },
   "ktexttemplate": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/ktexttemplate-6.23.0.tar.xz",
-    "hash": "sha256-BiOtf797OqIuD3ZhHC6cj6J2HMKf3LFUi852DNMo1JA="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/ktexttemplate-6.24.0.tar.xz",
+    "hash": "sha256-hQIfafYdCf5bGwEHXf9PyQtNNZj36DvdT+4x1KAUiOA="
   },
   "ktextwidgets": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/ktextwidgets-6.23.0.tar.xz",
-    "hash": "sha256-3PFtXCfTbOEaBbnUO2vh50uAagqd3SYQJkY6CqfifSI="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/ktextwidgets-6.24.0.tar.xz",
+    "hash": "sha256-uo99IQFKq836E+DMH/Wh22wEdh4IBnDKp2t+QWMIbRU="
   },
   "kunitconversion": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kunitconversion-6.23.0.tar.xz",
-    "hash": "sha256-LRIS74P+wp86uSRX0jIjCknE9mfFu3nja4o35ZJ7lkk="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kunitconversion-6.24.0.tar.xz",
+    "hash": "sha256-oM1YLkjDAtVrXrzqVgtVkPlLhhXb1UvGe80WVxSXn6Y="
   },
   "kuserfeedback": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kuserfeedback-6.23.0.tar.xz",
-    "hash": "sha256-yWkY0hrf7fXCM3pGkuwkbmKQ66lOXf3kyFfyT9cYdNg="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kuserfeedback-6.24.0.tar.xz",
+    "hash": "sha256-MAS+VBrPA7biIDter+3n+dmo/kHXfN0q7jXgPxOSmjA="
   },
   "kwallet": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kwallet-6.23.0.tar.xz",
-    "hash": "sha256-DPi9F8MwDHEkXCXU4P7lE7cwXM2X8o2aTI4yUoMzeic="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kwallet-6.24.0.tar.xz",
+    "hash": "sha256-CUom7CSi/JrnMJbEfaLZY3mWaO+eDkAEFioAguVPlSA="
   },
   "kwidgetsaddons": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kwidgetsaddons-6.23.0.tar.xz",
-    "hash": "sha256-uyXkBPcq4diXAprXUf6S9O4wMru2y0aTZB4SGP2yXq4="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kwidgetsaddons-6.24.0.tar.xz",
+    "hash": "sha256-3+Vj5YsNjHLoodpPN58DYQVS2GY+rGE+R6Kmo4TCAQc="
   },
   "kwindowsystem": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kwindowsystem-6.23.0.tar.xz",
-    "hash": "sha256-T3eUBdYWk9BVmmihgPTOq0CnT5L1CGY9aA1reaFt1ic="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kwindowsystem-6.24.0.tar.xz",
+    "hash": "sha256-IpHZWDbouBJjzuoMH/p8/ZJ3MTDW7dEwtDmHQWnxPlg="
   },
   "kxmlgui": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/kxmlgui-6.23.0.tar.xz",
-    "hash": "sha256-2RaDmJ/7dcXJay/0l4sp9JdnwfZIIrBNC/peKVMdsMM="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/kxmlgui-6.24.0.tar.xz",
+    "hash": "sha256-+H+IcyNnXYs2rp0VfOKYSKwOsXMf/QwK7J15QF55NhY="
   },
   "modemmanager-qt": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/modemmanager-qt-6.23.0.tar.xz",
-    "hash": "sha256-Ksm1LvvOB64FXiW3+5lslOUhIY2DNRwz8AYAkKuYtjw="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/modemmanager-qt-6.24.0.tar.xz",
+    "hash": "sha256-xlj/jhnifJ15gFUtQJQjP74K0ob1ppJ/poclXoToDtI="
   },
   "networkmanager-qt": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/networkmanager-qt-6.23.0.tar.xz",
-    "hash": "sha256-SOfl1arMtAlqHRpGtXCohc77SPpGMeidg7fvAOCoytI="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/networkmanager-qt-6.24.0.tar.xz",
+    "hash": "sha256-udRPgOBUNT+HtCdEgbMgZ22VvTg1/7v98Z708qLvD/8="
   },
   "prison": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/prison-6.23.0.tar.xz",
-    "hash": "sha256-nQyRdknzm2hf0bkphnRoCGnuAT+7gqLP1uczUAsIAjY="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/prison-6.24.0.tar.xz",
+    "hash": "sha256-OeorUf0OQFuWTB8i1krQERx5iViUWQ1ospcS193kzTQ="
   },
   "purpose": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/purpose-6.23.0.tar.xz",
-    "hash": "sha256-0VVFdNbdOUeU2vAAab3T+D1+MDoC0sRqGXMIHF3inV0="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/purpose-6.24.0.tar.xz",
+    "hash": "sha256-6V26I295vxZVoFgenxw85k00J1ATX95wDUY90gW+vEc="
   },
   "qqc2-desktop-style": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/qqc2-desktop-style-6.23.0.tar.xz",
-    "hash": "sha256-p6p+CyDVH/uR8ERmQKXgUjacQz70jjUmtPUHOEznmA0="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/qqc2-desktop-style-6.24.0.tar.xz",
+    "hash": "sha256-RZZ6G1lvHf0hNxlIJ1ozCrPt5v2U/f0i9q5esLEi3mQ="
   },
   "solid": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/solid-6.23.0.tar.xz",
-    "hash": "sha256-RIUC6jLI4Enr08rzTFx2j85/h58l+LXnAP0zANMXoMw="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/solid-6.24.0.tar.xz",
+    "hash": "sha256-L1BpCP8y/83ZkYh5BwtmbJOEsHlJPCX4BzVVPjMqU/0="
   },
   "sonnet": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/sonnet-6.23.0.tar.xz",
-    "hash": "sha256-+ujsA8p653bq7gQTGuoSgIInUqQ+3gPm+HFCWYBS9Mw="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/sonnet-6.24.0.tar.xz",
+    "hash": "sha256-9fEHvU0VTJO7rMcX7DQRvOvONRPfEDlF4gL/ofDumuc="
   },
   "syndication": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/syndication-6.23.0.tar.xz",
-    "hash": "sha256-znejmMmiFqlbocVYse6vaLhfzROGWdJB0JMS+RLLmBQ="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/syndication-6.24.0.tar.xz",
+    "hash": "sha256-meKCvyOgOY3ZoizpQWioIou/G3Kqr5xSFUtwuKdooFw="
   },
   "syntax-highlighting": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/syntax-highlighting-6.23.0.tar.xz",
-    "hash": "sha256-yV6sK6u+pAvhSeVZOf/kehT/sLw9CBA9PzLLMQNkw44="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/syntax-highlighting-6.24.0.tar.xz",
+    "hash": "sha256-BhxZRtxhcOz6kbnH1Pql7IHrU7tfhu2oYcLOdIplSG0="
   },
   "threadweaver": {
-    "version": "6.23.0",
-    "url": "mirror://kde/stable/frameworks/6.23/threadweaver-6.23.0.tar.xz",
-    "hash": "sha256-1IJuDY+vE1ZV0Vlpsn0P5vx0am0wjqNPBL7T3mBRiws="
+    "version": "6.24.0",
+    "url": "mirror://kde/stable/frameworks/6.24/threadweaver-6.24.0.tar.xz",
+    "hash": "sha256-qnYIlhOX5829yDYq6dHqumxbqdrjqEwRgw/OFV5e1G8="
   }
 }
\ No newline at end of file
