From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim-unwrapped-2_2: 2.2.4 -> 2.2.10
Date: Sat, 04 Jul 2026 19:47:00 +0000
Message-ID: <538469.patch.56a8d9225563@nixpkgs.nixlore.dev>
In-Reply-To: <538469@nixpkgs.nixlore.dev>
References: <538469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538469/commits/56a8d92255634a76a9f4d2c15ff4db38238b6d64
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nim-unwrapped-2_2/excpt-cstring-fix.patch | 17 ++++++++++++++
 .../nim-unwrapped-2_2/extra-mangling-2.patch  | 22 +++++++++----------
 pkgs/by-name/ni/nim-unwrapped-2_2/package.nix |  7 ++++--
 3 files changed, 33 insertions(+), 13 deletions(-)
 create mode 100644 pkgs/by-name/ni/nim-unwrapped-2_2/excpt-cstring-fix.patch

diff --git a/pkgs/by-name/ni/nim-unwrapped-2_2/excpt-cstring-fix.patch b/pkgs/by-name/ni/nim-unwrapped-2_2/excpt-cstring-fix.patch
new file mode 100644
index 000000000000..98a4e992243a
--- /dev/null
+++ b/pkgs/by-name/ni/nim-unwrapped-2_2/excpt-cstring-fix.patch
@@ -0,0 +1,17 @@
+diff --git a/lib/system/excpt.nim b/lib/system/excpt.nim
+index 85ea17a..2b51f5a 100644
+--- a/lib/system/excpt.nim
++++ b/lib/system/excpt.nim
+@@ -212,10 +212,10 @@ when defined(nativeStacktrace) and nativeStackTraceSupported:
+       if enabled:
+         if dlresult != 0:
+           var oldLen = s.len
+-          add(s, tempDlInfo.dli_fname)
++          add(s, cstrToStrBuiltin(tempDlInfo.dli_fname))
+           if tempDlInfo.dli_sname != nil:
+             for k in 1..max(1, 25-(s.len-oldLen)): add(s, ' ')
+-            add(s, tempDlInfo.dli_sname)
++            add(s, cstrToStrBuiltin(tempDlInfo.dli_sname))
+         else:
+           add(s, '?')
+           add(s, "\n")
diff --git a/pkgs/by-name/ni/nim-unwrapped-2_2/extra-mangling-2.patch b/pkgs/by-name/ni/nim-unwrapped-2_2/extra-mangling-2.patch
index cf384c95d5f6..eb0a031543de 100644
--- a/pkgs/by-name/ni/nim-unwrapped-2_2/extra-mangling-2.patch
+++ b/pkgs/by-name/ni/nim-unwrapped-2_2/extra-mangling-2.patch
@@ -2,7 +2,7 @@ diff --git a/compiler/modulegraphs.nim b/compiler/modulegraphs.nim
 index 77762d23a..59dd8903a 100644
 --- a/compiler/modulegraphs.nim
 +++ b/compiler/modulegraphs.nim
-@@ -503,7 +503,11 @@ proc uniqueModuleName*(conf: ConfigRef; m: PSym): string =
+@@ -506,7 +506,11 @@ proc uniqueModuleName*(conf: ConfigRef; m: PSym): string =
    for i in 0..<trunc:
      let c = rel[i]
      case c
@@ -19,9 +19,9 @@ diff --git a/compiler/modulepaths.nim b/compiler/modulepaths.nim
 index c9e6060e5..2b349f27c 100644
 --- a/compiler/modulepaths.nim
 +++ b/compiler/modulepaths.nim
-@@ -79,6 +79,17 @@ proc checkModuleName*(conf: ConfigRef; n: PNode; doLocalError=true): FileIndex =
-   else:
-     result = fileInfoIdx(conf, fullPath)
+@@ -83,6 +83,17 @@ type
+   SelectedBase = enum
+     FromProject, FromSearchPath, FromNimblePath
  
 +proc rot13(result: var string) =
 +  # don't mangle .nim
@@ -37,16 +37,16 @@ index c9e6060e5..2b349f27c 100644
  proc mangleModuleName*(conf: ConfigRef; path: AbsoluteFile): string =
    ## Mangle a relative module path to avoid path and symbol collisions.
    ##
-@@ -87,9 +98,11 @@ proc mangleModuleName*(conf: ConfigRef; path: AbsoluteFile): string =
-   ##
-   ## Example:
-   ## `foo-#head/../bar` becomes `@foo-@hhead@s..@sbar`
--  "@m" & relativeTo(path, conf.projectPath).string.multiReplace(
-+  result = "@m" & relativeTo(path, conf.projectPath).string.multiReplace(
+@@ -109,9 +120,11 @@ proc mangleModuleName*(conf: ConfigRef; path: AbsoluteFile): string =
+     of FromSearchPath: "@p"
+     of FromNimblePath: "@n"
+ 
+-  prefix & best.multiReplace(
++  result = prefix & best.multiReplace(
      {$os.DirSep: "@s", $os.AltSep: "@s", "#": "@h", "@": "@@", ":": "@c"})
 +  rot13(result)
  
  proc demangleModuleName*(path: string): string =
    ## Demangle a relative module path.
-   result = path.multiReplace({"@@": "@", "@h": "#", "@s": "/", "@m": "", "@c": ":"})
+   result = path.multiReplace({"@@": "@", "@h": "#", "@s": "/", "@m": "", "@p": "", "@n": "", "@c": ":"})
 +  rot13(result)
diff --git a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
index 6a3c02fe4485..5577ae79d919 100644
--- a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
+++ b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
@@ -13,12 +13,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nim-unwrapped";
-  version = "2.2.4";
+  version = "2.2.10";
   strictDeps = true;
 
   src = fetchurl {
     url = "https://nim-lang.org/download/nim-${finalAttrs.version}.tar.xz";
-    hash = "sha256-+CtBl1D8zlYfP4l6BIaxgBhoRddvtdmfJIzhZhCBicc=";
+    hash = "sha256-eVe37QBCBrzxC8xPO0dEFTh45i8kMVUqmo6dP0Do1dU=";
   };
 
   buildInputs = [
@@ -39,6 +39,9 @@ stdenv.mkDerivation (finalAttrs: {
     ./extra-mangling-2.patch
     # Mangle store paths of modules to prevent runtime dependence.
 
+    ./excpt-cstring-fix.patch
+    # Fix type mismatch: cstring should be converted to string with $
+
     ./openssl.patch
     # dlopen is widely used by Python, Ruby, Perl, ... what you're really telling me here is that your OS is fundamentally broken. That might be news for you, but it isn't for me.
   ];
