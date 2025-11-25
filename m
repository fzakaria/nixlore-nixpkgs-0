From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildDotnetModule: add dontPublish flag
Date: Tue, 25 Nov 2025 00:06:09 +0000
Message-ID: <464749.patch.2ce3397562aa@nixpkgs.nixlore.dev>
In-Reply-To: <464749@nixpkgs.nixlore.dev>
References: <464749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464749/commits/2ce3397562aaa6b3551f05794d48bf75c34c1c10
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/default.nix       |  1 +
 .../build-dotnet-module/hook/dotnet-hook.sh      | 16 +++++++++-------
 2 files changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/default.nix b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
index 393aa155eec5..e7bc9e80cbfd 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/default.nix
+++ b/pkgs/build-support/dotnet/build-dotnet-module/default.nix
@@ -38,6 +38,7 @@ let
       # Unfortunately, dotnet has no method for doing this automatically.
       # If unset, all executables in the projects root will get installed. This may cause bloat!
       executables ? null,
+      dontPublish ? false,
       # Packs a project as a `nupkg`, and installs it to `$out/share`. If set to `true`, the derivation can be used as a dependency for another dotnet project by adding it to `projectReferences`.
       packNupkg ? false,
       # The packages project file, which contains instructions on how to compile it. This can be an array of multiple project files as well.
diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
index 5491d5d54e7e..4747e2aa040c 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
@@ -420,13 +420,15 @@ dotnetInstallPhase() {
     done
   }
 
-  if (( ${#projectFiles[@]} == 0 )); then
-    dotnetPublish
-  else
-    local projectFile
-    for projectFile in "${projectFiles[@]}"; do
-      dotnetPublish "$projectFile"
-    done
+  if [[ -z "${dontPublish-}" ]]; then
+    if (( ${#projectFiles[@]} == 0 )); then
+      dotnetPublish
+    else
+      local projectFile
+      for projectFile in "${projectFiles[@]}"; do
+        dotnetPublish "$projectFile"
+      done
+    fi
   fi
 
   if [[ -n ${packNupkg-} ]]; then
