From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] cc-wrapper: fix missing cygstdc++ on cygwin non-cross
Date: Tue, 30 Sep 2025 16:24:11 +0000
Message-ID: <447520.patch.423952a84af0@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/423952a84af0cafbf588a03fb24e992b6ce07e64
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/cc-wrapper/default.nix | 20 +++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 9bb07456e8f2..72b468c31ed7 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -602,13 +602,19 @@ stdenvNoCC.mkDerivation {
       dontUnpack = true;
       installPhase =
         if targetPlatform.isCygwin then
-          ''
-            echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_bin}/lib" >> $out
-            # Work around build failure caused by the gnulib workaround for
-            # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114870. remove after
-            # gnulib is updated in core packages (e.g. iconv, gnupatch, gnugrep)
-            echo appendToVar configureFlags gl_cv_clean_version_stddef=yes >> $out
-          ''
+          (
+            ''
+              echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_bin}/lib" >> $out
+              # Work around build failure caused by the gnulib workaround for
+              # https://gcc.gnu.org/bugzilla/show_bug.cgi?id=114870. remove after
+              # gnulib is updated in core packages (e.g. iconv, gnupatch, gnugrep)
+              echo appendToVar configureFlags gl_cv_clean_version_stddef=yes >> $out
+            ''
+            # in a cross-toolchain, cygstdc++-6.dll is in /lib, but otherwise it's in /bin
+            + lib.optionalString (targetPlatform == hostPlatform) ''
+              echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_bin}/bin" >> $out
+            ''
+          )
         else
           ''
             echo addToSearchPath "LINK_DLL_FOLDERS" "${cc_solib}/lib" > $out
