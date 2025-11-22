From: "zeronobody0" <42700650+zeronobody0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] buildDotnetModule: requite useRuntime for `--runtime` flag in configurePhase
Date: Sat, 22 Nov 2025 21:58:06 +0000
Message-ID: <464114.patch.8c1e0938d1c6@nixpkgs.nixlore.dev>
In-Reply-To: <464114@nixpkgs.nixlore.dev>
References: <464114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464114/commits/8c1e0938d1c64bfc8a319ea6238f0062730f3b46
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/hook/dotnet-hook.sh           | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
index 5491d5d54e7e..0930976a9522 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
@@ -26,6 +26,10 @@ dotnetConfigurePhase() {
     fi
   fi
 
+  if [[ -n $useRuntime ]]; then
+    flags+=("--runtime" "$runtimeId")
+  fi
+
   dotnetRestore() {
     local -r projectFile="${1-}"
     for runtimeId in "${runtimeIds[@]}"; do
@@ -33,7 +37,6 @@ dotnetConfigurePhase() {
              -p:ContinuousIntegrationBuild=true \
              -p:Deterministic=true \
              -p:NuGetAudit=false \
-             --runtime "$runtimeId" \
              "${flags[@]}"
     done
   }
