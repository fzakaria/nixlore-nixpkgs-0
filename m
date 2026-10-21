From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] beamPackages.mixFodDepsSetupHook: replace certifi bundle with cacert
Date: Wed, 21 Oct 2026 02:41:41 +0000
Message-ID: <576652.patch.fdb7d51bd121@nixpkgs.nixlore.dev>
In-Reply-To: <576652@nixpkgs.nixlore.dev>
References: <576652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576652/commits/fdb7d51bd12101fdc6e6c44f3531c104b19a48ee
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5 low in claude-code/2.1.303
---
 .../beam-modules/hooks/mix-fod-deps-setup-hook.sh        | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh b/pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh
index 6c0567b196ea..21e10fae8d24 100755
--- a/pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh
+++ b/pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh
@@ -9,9 +9,12 @@ mixFodDepsPostUnpack() {
     export MIX_DEPS_PATH="$TEMPDIR/deps"
     cp --no-preserve=mode -R "${mixFodDeps}" "$MIX_DEPS_PATH"
 
-    if [ -f "$MIX_DEPS_PATH/castore/priv/cacerts.pem" ]; then
-      cp @caBundle@ "$MIX_DEPS_PATH/castore/priv/cacerts.pem"
-    fi
+    local dep
+    for dep in castore certifi; do
+      if [ -f "$MIX_DEPS_PATH/$dep/priv/cacerts.pem" ]; then
+        cp @caBundle@ "$MIX_DEPS_PATH/$dep/priv/cacerts.pem"
+      fi
+    done
   fi
 
   echo "Finished mixFodDepsPostUnpack"
