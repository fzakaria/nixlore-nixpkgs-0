From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] beamPackages.buildRebar3: replace certifi bundle with cacert
Date: Mon, 26 Oct 2026 02:46:17 +0000
Message-ID: <579058.patch.265d74d787c6@nixpkgs.nixlore.dev>
In-Reply-To: <579058@nixpkgs.nixlore.dev>
References: <579058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579058/commits/265d74d787c6e7aad49693066dce7530a6a2253b
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5 low in claude-code/2.1.303
(cherry picked from commit 38c94b1183f44fb74ce33dae47e1f798280bd59f)
---
 pkgs/development/beam-modules/build-rebar3.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
index 1145905996bc..106d71df03b9 100644
--- a/pkgs/development/beam-modules/build-rebar3.nix
+++ b/pkgs/development/beam-modules/build-rebar3.nix
@@ -6,6 +6,7 @@
   rebar3WithPlugins,
   rebarDevendorPatchHook,
 
+  cacert,
   libyaml,
   openssl,
 
@@ -82,5 +83,10 @@ lib.extendMkDerivation {
       passthru = {
         inherit beamDeps;
       };
+    }
+    // lib.optionalAttrs (args.name == "certifi") {
+      postPatch = (args.postPatch or "") + ''
+        cp ${cacert}/etc/ssl/certs/ca-bundle.crt priv/cacerts.pem
+      '';
     };
 }
