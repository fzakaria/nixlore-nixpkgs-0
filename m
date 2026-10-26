From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages: don't copy cacert trust store, but symlink them
Date: Mon, 26 Oct 2026 10:31:21 +0000
Message-ID: <579170.patch.c7ce76ce4f3c@nixpkgs.nixlore.dev>
In-Reply-To: <579170@nixpkgs.nixlore.dev>
References: <579170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579170/commits/c7ce76ce4f3ca95abd95185c451ea819d6642a23
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way a future scanning infrastructure like
https://github.com/zimbatm/nix-cacert-scan wouldn't flag this as false positive.
---
 pkgs/development/beam-modules/build-mix.nix                    | 2 +-
 pkgs/development/beam-modules/build-rebar3.nix                 | 2 +-
 pkgs/development/beam-modules/hex/default.nix                  | 2 +-
 pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index a4bf7a7a3203..f2db100d80e8 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -94,7 +94,7 @@ lib.extendMkDerivation {
     }
     // lib.optionalAttrs (args.name == "castore") {
       postPatch = (args.postPatch or "") + ''
-        cp ${cacert}/etc/ssl/certs/ca-bundle.crt priv/cacerts.pem
+        ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt priv/cacerts.pem
       '';
     };
 }
diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
index 7b02a26db0fe..aab84c27e782 100644
--- a/pkgs/development/beam-modules/build-rebar3.nix
+++ b/pkgs/development/beam-modules/build-rebar3.nix
@@ -90,7 +90,7 @@ lib.extendMkDerivation {
     }
     // lib.optionalAttrs (args.name == "certifi") {
       postPatch = (args.postPatch or "") + ''
-        cp ${cacert}/etc/ssl/certs/ca-bundle.crt priv/cacerts.pem
+        ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt priv/cacerts.pem
       '';
     };
 }
diff --git a/pkgs/development/beam-modules/hex/default.nix b/pkgs/development/beam-modules/hex/default.nix
index b34b350907ff..90bbc7fa4b0b 100644
--- a/pkgs/development/beam-modules/hex/default.nix
+++ b/pkgs/development/beam-modules/hex/default.nix
@@ -29,7 +29,7 @@ let
       };
 
       postPatch = ''
-        cp ${cacert}/etc/ssl/certs/ca-bundle.crt lib/hex/http/ca-bundle.crt
+        ln -sf ${cacert}/etc/ssl/certs/ca-bundle.crt lib/hex/http/ca-bundle.crt
       '';
 
       setupHook = writeText "setupHook.sh" ''
diff --git a/pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh b/pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh
index 21e10fae8d24..04f7a1ee3004 100755
--- a/pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh
+++ b/pkgs/development/beam-modules/hooks/mix-fod-deps-setup-hook.sh
@@ -12,7 +12,7 @@ mixFodDepsPostUnpack() {
     local dep
     for dep in castore certifi; do
       if [ -f "$MIX_DEPS_PATH/$dep/priv/cacerts.pem" ]; then
-        cp @caBundle@ "$MIX_DEPS_PATH/$dep/priv/cacerts.pem"
+        ln -sf @caBundle@ "$MIX_DEPS_PATH/$dep/priv/cacerts.pem"
       fi
     done
   fi
