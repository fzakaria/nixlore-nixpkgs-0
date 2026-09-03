From: "sollniss" <sollniss@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sogo: don't embed the compile command line in installed binaries
Date: Thu, 03 Sep 2026 15:17:48 +0000
Message-ID: <559551.patch.86922aed38d2@nixpkgs.nixlore.dev>
In-Reply-To: <559551@nixpkgs.nixlore.dev>
References: <559551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559551/commits/86922aed38d27988ccd43389690e797feff82661
X-GitHub-Login: sollniss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same .GCC.command.line issue as sope: -frecord-gcc-switches from
general.make kept clang, llvm, gcc and gnustep-base's dev output in the
runtime closure.

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/so/sogo/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/so/sogo/package.nix b/pkgs/by-name/so/sogo/package.nix
index 366371d0e079..82447f6f940d 100644
--- a/pkgs/by-name/so/sogo/package.nix
+++ b/pkgs/by-name/so/sogo/package.nix
@@ -58,6 +58,12 @@ clangStdenv.mkDerivation rec {
   patches = lib.optional enableActiveSync ./enable-activesync.patch;
 
   postPatch = ''
+    # Don't record the compile command line in .GCC.command.line sections of
+    # the installed binaries: it embeds the store paths of the whole toolchain
+    # and turns clang, llvm and gcc into runtime dependencies.
+    substituteInPlace general.make \
+      --replace-fail ' $(call cc-option,-frecord-gcc-switches)' ""
+
     # Exclude NIX_ variables
     sed -i 's/grep GNUSTEP_/grep ^GNUSTEP_/g' configure
 
