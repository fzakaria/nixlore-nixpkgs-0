From: "zeronobody0" <42700650+zeronobody0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] buildDotnetModule: allow useRuntime to be overwritten by _dotnetIsSolution (as in other hooks)
Date: Sat, 22 Nov 2025 21:58:08 +0000
Message-ID: <464114.patch.7e7a02ab4dbc@nixpkgs.nixlore.dev>
In-Reply-To: <464114@nixpkgs.nixlore.dev>
References: <464114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464114/commits/7e7a02ab4dbcaa405453e1b853d843700841a577
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dotnet/build-dotnet-module/hook/dotnet-hook.sh            | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
index a68b51d98c15..3b614ece8774 100644
--- a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
+++ b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
@@ -28,6 +28,10 @@ dotnetConfigurePhase() {
 
   dotnetRestore() {
     local -r projectFile="${1-}"
+
+    local useRuntime=
+    _dotnetIsSolution "$projectFile" || useRuntime=1
+
     for runtimeId in "${runtimeIds[@]}"; do
       local runtimeIdFlags=()
       if [[ -n $useRuntime ]]; then
