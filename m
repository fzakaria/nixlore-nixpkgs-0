From: "zeronobody0" <42700650+zeronobody0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] buildDotnetModule: use runtimeIdFlags logic for `--runtime` in configure phase
Date: Sat, 22 Nov 2025 21:58:07 +0000
Message-ID: <464114.patch.ca4daaf1d7cd@nixpkgs.nixlore.dev>
In-Reply-To: <464114@nixpkgs.nixlore.dev>
References: <464114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464114/commits/ca4daaf1d7cd4af5af0b7c6c6a9d26c390d47dbf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/hook/dotnet-hook.sh     | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
index 0930976a9522..a68b51d98c15 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
@@ -26,17 +26,19 @@ dotnetConfigurePhase() {
     fi
   fi
 
-  if [[ -n $useRuntime ]]; then
-    flags+=("--runtime" "$runtimeId")
-  fi
-
   dotnetRestore() {
     local -r projectFile="${1-}"
     for runtimeId in "${runtimeIds[@]}"; do
+      local runtimeIdFlags=()
+      if [[ -n $useRuntime ]]; then
+        runtimeIdFlags+=("--runtime" "$runtimeId")
+      fi
+
       dotnet restore ${1+"$projectFile"} \
              -p:ContinuousIntegrationBuild=true \
              -p:Deterministic=true \
              -p:NuGetAudit=false \
+             "${runtimeIdFlags[@]}" \
              "${flags[@]}"
     done
   }
