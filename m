From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] beamPackages.mixFodDepsSetupHook: replace castore bundle with cacert
Date: Wed, 21 Oct 2026 02:41:39 +0000
Message-ID: <576652.patch.af769820752c@nixpkgs.nixlore.dev>
In-Reply-To: <576652@nixpkgs.nixlore.dev>
References: <576652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576652/commits/af769820752c71bea3f5288d7b7e9be6a8dccf31
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5 low in claude-code/2.1.303
---
 pkgs/development/beam-modules/hooks/default.nix               | 2 ++
 .../development/beam-modules/hooks/mix-fod-deps-setup-hook.sh | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/beam-modules/hooks/default.nix b/pkgs/development/beam-modules/hooks/default.nix
index 495b9532cc5a..e78eac6bceea 100644
--- a/pkgs/development/beam-modules/hooks/default.nix
+++ b/pkgs/development/beam-modules/hooks/default.nix
@@ -1,4 +1,5 @@
 {
+  cacert,
   lib,
   makeSetupHook,
 }:
@@ -40,6 +41,7 @@
 
   mixFodDepsSetupHook = makeSetupHook {
     name = "mix-fod-deps-setup-hook";
+    substitutions.caBundle = "${cacert}/etc/ssl/certs/ca-bundle.crt";
     meta.license = lib.licenses.mit;
   } ./mix-fod-deps-setup-hook.sh;
 
diff --git a/pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh b/pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh
index 2c5235050b58..6c0567b196ea 100755
--- a/pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh
+++ b/pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh
@@ -8,6 +8,10 @@ mixFodDepsPostUnpack() {
     # writable, thus a copy to the $TEMPDIR is inevitable here.
     export MIX_DEPS_PATH="$TEMPDIR/deps"
     cp --no-preserve=mode -R "${mixFodDeps}" "$MIX_DEPS_PATH"
+
+    if [ -f "$MIX_DEPS_PATH/castore/priv/cacerts.pem" ]; then
+      cp @caBundle@ "$MIX_DEPS_PATH/castore/priv/cacerts.pem"
+    fi
   fi
 
   echo "Finished mixFodDepsPostUnpack"
