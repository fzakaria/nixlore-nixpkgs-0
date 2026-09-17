From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/33] patch-shebangs.sh: do not explicitly check empty paths
Date: Thu, 17 Sep 2026 10:09:01 +0000
Message-ID: <564161.patch.775aea41294f@nixpkgs.nixlore.dev>
In-Reply-To: <564161@nixpkgs.nixlore.dev>
References: <564161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564161/commits/775aea41294f09e49dc3fccf679e1f6956cffedb
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/patch-shebangs.sh | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/patch-shebangs.sh b/pkgs/build-support/setup-hooks/patch-shebangs.sh
index b7d343f144d8..10d1eba41dd8 100644
--- a/pkgs/build-support/setup-hooks/patch-shebangs.sh
+++ b/pkgs/build-support/setup-hooks/patch-shebangs.sh
@@ -92,15 +92,6 @@ patchShebangs() {
 
         nixTalkativeLog "Using $pathName to find candidates for new interpreter line: ${!pathName}"
 
-        if [ -z "${!pathName}" ]; then
-            echo "error: $pathName is empty: cannot find candidates for new interpreter line $oldInterpreterLine"
-            if [ -n $strictDeps ] && [ "$pathName" = HOST_PATH ]; then
-                # This is a common side effect of enabling strictDeps, explicitly mention this
-                echo "note: strictDeps are enabled: candidate packages should be added to buildInputs to appear in $pathName"
-            fi
-            return 1
-        fi
-
         if [[ "$oldPath" == *"/bin/env" ]]; then
             if [[ $arg0 == "-S" ]]; then
                 arg0=${args%% *}
