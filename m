From: =?utf-8?q?Cl=C3=A9ment_Fournier?= <git@cfournier.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildDartApplication: don't quote the runtimeDependencies LD_LIBRARY_PATH
Date: Thu, 03 Dec 2026 13:10:11 +0000
Message-ID: <597053.patch.8536543387be@nixpkgs.nixlore.dev>
In-Reply-To: <597053@nixpkgs.nixlore.dev>
References: <597053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597053/commits/8536543387beb62b8fcc7c9c2febc3761186d1dc
X-GitHub-Login: oowekyala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since 3650b5b0e867, wrapProgram no longer goes through eval, so the
escaped quotes around $APPLICATION_LD_LIBRARY_PATH are not expanded
anymore: LD_LIBRARY_PATH gets "/nix/store/...-zlib/lib" with literal
quotes, which prevents finding this library at load time.

This commit fixes localsend and cwtch-ui not starting, possibly other
wrapped dart programs.

Assisted-by: Claude Opus 5.5 <noreply@anthropic.com>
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
