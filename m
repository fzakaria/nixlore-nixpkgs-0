From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnet-hook.sh: fix library path in wrapper
Date: Mon, 11 Aug 2025 15:17:36 +0000
Message-ID: <432846.patch.a298a4dd79a4@nixpkgs.nixlore.dev>
In-Reply-To: <432846@nixpkgs.nixlore.dev>
References: <432846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432846/commits/a298a4dd79a47d46230a3d8a54a1958db445db17
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes: 8713126d0f7d07fc56cc0ac4d901ae0a597a62b2
---
 .../dotnet/build-dotnet-module/hook/dotnet-hook.sh              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
index 5edaa1b89dc4..0b12e9fd4d50 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
@@ -251,7 +251,7 @@ dotnetFromEnv'
 
   local wrapperFlags=()
   if (( ${#runtimeDeps[@]} > 0 )); then
-    local libraryPath=("${dotnetRuntimeDeps[@]/%//lib}")
+    local libraryPath=("${runtimeDeps[@]/%//lib}")
     local OLDIFS="$IFS" IFS=':'
     wrapperFlags+=("--suffix" "LD_LIBRARY_PATH" ":" "${libraryPath[*]}")
     IFS="$OLDIFS"
