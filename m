From: "yueyinqiu" <yueyinqiu@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] no fs support
Date: Wed, 15 Jul 2026 14:43:00 +0000
Message-ID: <542256.patch.4ae03269d86e@nixpkgs.nixlore.dev>
In-Reply-To: <542256@nixpkgs.nixlore.dev>
References: <542256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542256/commits/4ae03269d86e20a041958b6117cd8ec9a41f58e3
X-GitHub-Login: yueyinqiu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/hook/dotnet-hook.sh              | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
index 97a9269ae3a7..e533a3376024 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
@@ -13,7 +13,7 @@ dotnetConfigurePhase() {
   concatTo _rawProjectFiles dotnetProjectFiles
   local -a _convertedProjectFiles=()
   for f in "${_rawProjectFiles[@]}"; do
-    if [[ "$f" == *.cs || "$f" == *.fs ]]; then
+    if [[ "$f" == *.cs ]]; then
       dotnet project convert "$f"
       local baseName="${f##*/}"
       local baseNameNoExt="${baseName%.*}"
