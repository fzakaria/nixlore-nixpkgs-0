From: "js6pak" <me@6pak.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dotnetCorePackages.autoPatchcilHook: don't crash on empty libs
Date: Mon, 16 Mar 2026 20:48:38 +0000
Message-ID: <500511.patch.833350c8af51@nixpkgs.nixlore.dev>
In-Reply-To: <500511@nixpkgs.nixlore.dev>
References: <500511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500511/commits/833350c8af51a92e004a8dd69995a49cd111792b
X-GitHub-Login: js6pak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../build-support/dotnet/auto-patchcil-hook/auto-patchcil.sh | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/build-support/dotnet/auto-patchcil-hook/auto-patchcil.sh b/pkgs/build-support/dotnet/auto-patchcil-hook/auto-patchcil.sh
index 205262e11160..39497845d46e 100644
--- a/pkgs/build-support/dotnet/auto-patchcil-hook/auto-patchcil.sh
+++ b/pkgs/build-support/dotnet/auto-patchcil-hook/auto-patchcil.sh
@@ -90,9 +90,12 @@ autoPatchcil() {
         --rid "$rid"
         "${ignoreMissingDepsArray[@]}"
         --paths "$@"
-        --libs "${autoPatchcilLibs[@]}"
     )
 
+    if (( ${#autoPatchcilLibs[@]} > 0 )); then
+        autoPatchcilFlags+=(--libs "${autoPatchcilLibs[@]}")
+    fi
+
     # shellcheck disable=SC2016
     echoCmd 'patchcil auto flags' "${autoPatchcilFlags[@]}"
     @patchcil@ auto "${autoPatchcilFlags[@]}"
