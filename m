From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] WIP: pcre2: fix cygwin build
Date: Tue, 30 Sep 2025 16:23:59 +0000
Message-ID: <447520.patch.5ce9b5b8169c@nixpkgs.nixlore.dev>
In-Reply-To: <447520@nixpkgs.nixlore.dev>
References: <447520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447520/commits/5ce9b5b8169cb8779d1301db48484bacc8776ee6
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/pcre2/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/libraries/pcre2/default.nix b/pkgs/development/libraries/pcre2/default.nix
index 2c56ea3a7cc4..3e00b4b353f8 100644
--- a/pkgs/development/libraries/pcre2/default.nix
+++ b/pkgs/development/libraries/pcre2/default.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchurl,
+  fetchpatch2,
   updateAutotoolsGnuConfigScriptsHook,
   # Causes consistent segfaults on ELFv1 PPC64 when trying to use Perl regex in gnugrep
   # https://github.com/PCRE2Project/pcre2/issues/762
@@ -17,6 +18,14 @@ stdenv.mkDerivation rec {
     hash = "sha256-FfvFq6a+7gsXrssEYCrjlDI5OroevY45t8q/fbiDKZ8=";
   };
 
+  ${if stdenv.hostPlatform.isCygwin then "patches" else null} =
+    lib.optional stdenv.hostPlatform.isCygwin
+      (fetchpatch2 {
+        url = "https://cygwin.com/cgit/cygwin-packages/pcre2/plain/pcre2-10.46-cygwin-jit.patch?id=45f4a0514d89311078f4a6d0bc4d12bcc2c3d4c6";
+        hash = "sha256-9fDAzjDgrM016IR8gCzEHn0ZrXhvwTdcjbzSlAV59Zg=";
+        stripLen = 1;
+      });
+
   nativeBuildInputs = [ updateAutotoolsGnuConfigScriptsHook ];
 
   configureFlags = [
