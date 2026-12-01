From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] rusty-v8: fix build on 26.05 and older GN version
Date: Tue, 01 Dec 2026 13:17:33 +0000
Message-ID: <596101.patch.e8987463489c@nixpkgs.nixlore.dev>
In-Reply-To: <596101@nixpkgs.nixlore.dev>
References: <596101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596101/commits/e8987463489cdbb300c9cafdf50b18707b9800bc
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/deno/rusty-v8/gn_inputs_fix.patch | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/de/deno/rusty-v8/gn_inputs_fix.patch b/pkgs/by-name/de/deno/rusty-v8/gn_inputs_fix.patch
index 19a8a7a86a0a..d75a439e0d14 100644
--- a/pkgs/by-name/de/deno/rusty-v8/gn_inputs_fix.patch
+++ b/pkgs/by-name/de/deno/rusty-v8/gn_inputs_fix.patch
@@ -3,6 +3,15 @@ diff --git a/build/toolchain/gcc_toolchain.gni b/build/toolchain/gcc_toolchain.g
 index b9b5b0d76..4004f306e 100644
 --- a/build/toolchain/gcc_toolchain.gni
 +++ b/build/toolchain/gcc_toolchain.gni
+@@ -409,8 +409,6 @@ template("single_gcc_toolchain") {
+         command = "cmd /s /c \"\"$python_path\" $tool_wrapper_path delete-file {{output}} && $command\""
+       } else {
+         command = "rm -f {{output}} && $command"
+-        inputs =
+-            [ get_path_info(rebase_path(ar, ".", root_out_dir), "abspath") ]
+       }
+ 
+       # Almost all targets build with //build/config/compiler:thin_archive which
 @@ -712,7 +712,6 @@ template("single_gcc_toolchain") {
              "$rustc_common_args {{rustdeps}} {{externs}} SOURCES {{sources}}"
          command = "$rustc_wrapper --depfile=$depfile --emit=dep-info=$depfile,link -o $libname -- -Clinker=\"${invoker.cxx}\" {{source}} LDFLAGS RUSTENV {{rustenv}}"
