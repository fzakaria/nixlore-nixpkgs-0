From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] dotnetCorePackages.autoPatchcilHook: fix conflict with autoPatchelfHook
Date: Mon, 16 Mar 2026 20:48:37 +0000
Message-ID: <500511.patch.9b876096f988@nixpkgs.nixlore.dev>
In-Reply-To: <500511@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511/commits/9b876096f98857f73fd632cb46095447130a6937
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/dotnet/auto-patchcil-hook/auto-patchcil.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/dotnet/auto-patchcil-hook/auto-patchcil.sh b/pkgs/build-support/dotnet/auto-patchcil-hook/auto-patchcil.sh
index 898ad68cb969..205262e11160 100644
--- a/pkgs/build-support/dotnet/auto-patchcil-hook/auto-patchcil.sh
+++ b/pkgs/build-support/dotnet/auto-patchcil-hook/auto-patchcil.sh
@@ -4,13 +4,13 @@
 declare -a autoPatchcilLibs
 declare -a extraAutoPatchcilLibs
 
-gatherLibraries() {
+gatherAutoPatchcilLibraries() {
     if [ -d "$1/lib" ]; then
         autoPatchcilLibs+=("$1/lib")
     fi
 }
 
-addEnvHooks "${targetOffset:?}" gatherLibraries
+addEnvHooks "${targetOffset:?}" gatherAutoPatchcilLibraries
 
 # Can be used to manually add additional directories with shared object files
 # to be included for the next autoPatchcil invocation.
