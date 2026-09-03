From: "sollniss" <sollniss@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] sope: don't embed the compile command line in installed binaries
Date: Thu, 03 Sep 2026 15:17:47 +0000
Message-ID: <559551.patch.dd516856e648@nixpkgs.nixlore.dev>
In-Reply-To: <559551@nixpkgs.nixlore.dev>
References: <559551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559551/commits/dd516856e6481a687fe9aaf049f051513d191be5
X-GitHub-Login: sollniss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

general.make builds with -frecord-gcc-switches, which makes clang store the
full command line in a .GCC.command.line ELF section. strip -S does not
remove that section, so the store paths of clang, llvm and gcc stayed as
runtime references.

Co-Authored-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 pkgs/by-name/so/sope/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index 652003a12876..e8765ddaa781 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -23,6 +23,14 @@ clangStdenv.mkDerivation rec {
     hash = "sha256-0G28qDXygDe/TJ2znNE+NVQry3bkqUO59jqtJm/t2S4=";
   };
 
+  postPatch = ''
+    # Don't record the compile command line in .GCC.command.line sections of
+    # the installed binaries: it embeds the store paths of the whole toolchain
+    # and turns clang, llvm and gcc into runtime dependencies.
+    substituteInPlace general.make \
+      --replace-fail ' $(call cc-option,-frecord-gcc-switches)' ""
+  '';
+
   nativeBuildInputs = lib.optional (libpq != null) libpq.pg_config;
   buildInputs = [
     gnustep-base
