From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.unittestCheckHook: make discover optional
Date: Sat, 08 Aug 2026 15:40:25 +0000
Message-ID: <550521.patch.9f90bb0e193d@nixpkgs.nixlore.dev>
In-Reply-To: <550521@nixpkgs.nixlore.dev>
References: <550521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550521/commits/9f90bb0e193dab691d56860e75aa226e9013e7cc
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../interpreters/python/hooks/unittest-check-hook.sh       | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
index 3ee947e278e6..151ea81cf134 100644
--- a/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
+++ b/pkgs/development/interpreters/python/hooks/unittest-check-hook.sh
@@ -10,11 +10,16 @@ unittestCheckPhase() {
     local -a flagsArray=()
 
     # Compatibility layer to the obsolete unittestFlagsArray
+    if [[ -z "${dontUseUnittestDiscover-}" ]]; then
+      flagsArray+=("discover")
+    fi
+
     eval "flagsArray+=(${unittestFlagsArray[*]-})"
 
     concatTo flagsArray unittestFlags
+
     echoCmd 'unittest flags' "${flagsArray[@]}"
-    @pythonCheckInterpreter@ -m unittest discover "${flagsArray[@]}"
+    @pythonCheckInterpreter@ -m unittest "${flagsArray[@]}"
 
     runHook postCheck
     echo "Finished executing unittestCheckPhase"
