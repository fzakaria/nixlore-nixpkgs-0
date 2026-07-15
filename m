From: "yueyinqiu" <yueyinqiu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] build-dotnet-module single file app support
Date: Wed, 15 Jul 2026 14:42:59 +0000
Message-ID: <542256.patch.6e2329df4195@nixpkgs.nixlore.dev>
In-Reply-To: <542256@nixpkgs.nixlore.dev>
References: <542256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542256/commits/6e2329df4195ca8bf0edbea9954fd560f57cff16
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-dotnet-module/hook/dotnet-hook.sh   | 32 +++++++++++++++++++
 1 file changed, 32 insertions(+)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
index 4747e2aa040c..97a9269ae3a7 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
@@ -9,6 +9,38 @@ dotnetConfigurePhase() {
 
   runHook preConfigure
 
+  local -a _rawProjectFiles=()
+  concatTo _rawProjectFiles dotnetProjectFiles
+  local -a _convertedProjectFiles=()
+  for f in "${_rawProjectFiles[@]}"; do
+    if [[ "$f" == *.cs || "$f" == *.fs ]]; then
+      dotnet project convert "$f"
+      local baseName="${f##*/}"
+      local baseNameNoExt="${baseName%.*}"
+      local dirName="$(dirname "$f")"
+      _convertedProjectFiles+=("$dirName/$baseNameNoExt/$baseNameNoExt.csproj")
+    else
+      _convertedProjectFiles+=("$f")
+    fi
+  done
+  dotnetProjectFiles=("${_convertedProjectFiles[@]}")
+
+  local -a _rawTestProjectFiles=()
+  concatTo _rawTestProjectFiles dotnetTestProjectFiles
+  local -a _convertedTestProjectFiles=()
+  for f in "${_rawTestProjectFiles[@]}"; do
+    if [[ "$f" == *.cs || "$f" == *.fs ]]; then
+      dotnet project convert "$f"
+      local baseName="${f##*/}"
+      local baseNameNoExt="${baseName%.*}"
+      local dirName="$(dirname "$f")"
+      _convertedTestProjectFiles+=("$dirName/$baseNameNoExt/$baseNameNoExt.csproj")
+    else
+      _convertedTestProjectFiles+=("$f")
+    fi
+  done
+  dotnetTestProjectFiles=("${_convertedTestProjectFiles[@]}")
+
   local -a projectFiles flags runtimeIds
   concatTo projectFiles dotnetProjectFiles dotnetTestProjectFiles
   concatTo flags dotnetFlags dotnetRestoreFlags
