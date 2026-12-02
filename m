From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dartHooks.dartFixupHook: fix LD_LIBRARY_PATH quoting
Date: Wed, 02 Dec 2026 16:39:40 +0000
Message-ID: <596702.patch.e1c68af26ca3@nixpkgs.nixlore.dev>
In-Reply-To: <596702@nixpkgs.nixlore.dev>
References: <596702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596702/commits/e1c68af26ca3bd587a4ceeadc2936827f720ecdf
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../dart/build-dart-application/hooks/dart-fixup-hook.sh        | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh b/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
index 698a1f610958..f17cca78538a 100644
--- a/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
+++ b/pkgs/build-support/dart/build-dart-application/hooks/dart-fixup-hook.sh
@@ -15,7 +15,7 @@ dartFixupHook() {
       addToSearchPath APPLICATION_LD_LIBRARY_PATH "${runtimeDependency}/lib"
     done
     if [[ ! -z "$APPLICATION_LD_LIBRARY_PATH" ]]; then
-        wrapProgramArgs+=(--suffix LD_LIBRARY_PATH : \"$APPLICATION_LD_LIBRARY_PATH\")
+        wrapProgramArgs+=(--suffix LD_LIBRARY_PATH : "$APPLICATION_LD_LIBRARY_PATH")
     fi
 
     wrapProgramArgs+=("${extraWrapProgramArgs[@]}")
