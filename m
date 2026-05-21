From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mono: remove redundant bootstrap runtime substitutions
Date: Thu, 21 May 2026 03:47:40 +0000
Message-ID: <522466.patch.edf53eea1274@nixpkgs.nixlore.dev>
In-Reply-To: <522466@nixpkgs.nixlore.dev>
References: <522466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522466/commits/edf53eea1274e730901128f7a77dd275a4b85c56
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Pi (gpt-6.2-sol)
---
 .../development/compilers/mono/bootstrap/default.nix | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/pkgs/development/compilers/mono/bootstrap/default.nix b/pkgs/development/compilers/mono/bootstrap/default.nix
index e39490aebd80..9876118950ad 100644
--- a/pkgs/development/compilers/mono/bootstrap/default.nix
+++ b/pkgs/development/compilers/mono/bootstrap/default.nix
@@ -98,18 +98,6 @@ lib.makeScope newScope (
             --replace-fail '__TIME__' '"00:00:00"'
         fi
       fi
-      if [ -f mono/utils/mono-dl.c ] && grep -q "void\* mono_dl_open" mono/utils/mono-dl.c; then
-        substituteInPlace mono/utils/mono-dl.c \
-          --replace-fail "void* mono_dl_open" "__attribute__((visibility(\"default\"))) void* mono_dl_open"
-      fi
-      if [ -f mono/metadata/loader.c ] && grep -q "void mono_loader_register_module" mono/metadata/loader.c; then
-        substituteInPlace mono/metadata/loader.c \
-          --replace-fail "void mono_loader_register_module" "__attribute__((visibility(\"default\"))) void mono_loader_register_module"
-      fi
-      if [ -f mono/btls/Makefile.am ] && grep -q -- "-DENABLE_ASSEMBLER=1" mono/btls/Makefile.am; then
-        substituteInPlace mono/btls/Makefile.am \
-          --replace-fail "-DENABLE_ASSEMBLER=1" "-DENABLE_ASSEMBLER=1 -DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-      fi
       if [ -f mono/btls/Makefile.am ] && grep -q "CMAKE_ARGS = " mono/btls/Makefile.am; then
         substituteInPlace mono/btls/Makefile.am \
           --replace-fail "CMAKE_ARGS = " "CMAKE_ARGS = -DCMAKE_POLICY_VERSION_MINIMUM=3.5 "
