From: "androvonx95" <androvonx95@tutamail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcron: 1.2.1 -> 1.2.3
Date: Sun, 19 Jul 2026 19:19:32 +0000
Message-ID: <543593.patch.c0295f7d231c@nixpkgs.nixlore.dev>
In-Reply-To: <543593@nixpkgs.nixlore.dev>
References: <543593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543593/commits/c0295f7d231cc6575f79b5002305267730be219c
X-GitHub-Login: androvonx95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Drop -static from the new crontab-access helper: Nix has no static libc
by default and cannot install setuid binaries into the store. Also fix
system crontab parsing for usernames starting with an underscore, which
breaks the test suite on Darwin.

https://git.savannah.gnu.org/cgit/mcron.git/log/?h=v1.2.3

Assisted-by: Claude Opus 4.8
Co-authored-by: Michael Daniels <mdaniels5757@gmail.com>
---
 pkgs/by-name/mc/mcron/mac-username.patch | 11 +++++++++++
 pkgs/by-name/mc/mcron/package.nix        | 13 ++++++++++---
 2 files changed, 21 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/by-name/mc/mcron/mac-username.patch

diff --git a/pkgs/by-name/mc/mcron/mac-username.patch b/pkgs/by-name/mc/mcron/mac-username.patch
new file mode 100644
index 000000000000..3899566368b6
--- /dev/null
+++ b/pkgs/by-name/mc/mcron/mac-username.patch
@@ -0,0 +1,11 @@
+--- a/src/mcron/vixie-specification.scm
++++ b/src/mcron/vixie-specification.scm
+@@ -67,7 +67,7 @@
+ 
+ (define parse-system-vixie-line-regexp
+   (make-regexp (string-append "^[[:space:]]*(([^[:space:]]+[[:space:]]+){5})"
+-                              "([[:alpha:]][[:alnum:]_]*)[[:space:]]+(.*)$")))
++                              "([[:alpha:]_][[:alnum:]_.-]*)[[:space:]]+(.*)$")))
+ 
+ (define (parse-system-vixie-line line)
+   (let ((match (regexp-exec parse-system-vixie-line-regexp line)))
\ No newline at end of file
diff --git a/pkgs/by-name/mc/mcron/package.nix b/pkgs/by-name/mc/mcron/package.nix
index c673770e9d92..f1b9c180b942 100644
--- a/pkgs/by-name/mc/mcron/package.nix
+++ b/pkgs/by-name/mc/mcron/package.nix
@@ -8,16 +8,23 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mcron";
-  version = "1.2.1";
+  version = "1.2.3";
 
   src = fetchurl {
     url = "mirror://gnu/mcron/mcron-${finalAttrs.version}.tar.gz";
-    sha256 = "0bkn235g2ia4f7ispr9d55c7bc18282r3qd8ldhh5q2kiin75zi0";
+    sha256 = "sha256-G8jA02LTsaMPoAcdf6tpa7/B2h7VNsQuBIC7n/0iFU4=";
   };
 
-  # don't attempt to chmod +s files in the nix store
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [
+    ./mac-username.patch
+  ];
+
+  # Setuid is not usable from the Nix store; also drop -static on the
+  # crontab-access helper (needs a static libc, fails on Darwin).
   postPatch = ''
     sed -E -i '/chmod u\+s/d' Makefile.in
+    substituteInPlace Makefile.in \
+      --replace-fail 'bin_crontab_access_LDFLAGS = -static' 'bin_crontab_access_LDFLAGS ='
   '';
 
   nativeBuildInputs = [ pkg-config ];
