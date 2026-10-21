From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] beamPackages.buildRebar3: replace certifi bundle with cacert
Date: Wed, 21 Oct 2026 02:41:40 +0000
Message-ID: <576652.patch.38c94b1183f4@nixpkgs.nixlore.dev>
In-Reply-To: <576652@nixpkgs.nixlore.dev>
References: <576652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576652/commits/38c94b1183f44fb74ce33dae47e1f798280bd59f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5.5 low in claude-code/2.1.303
---
 pkgs/development/beam-modules/build-rebar3.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
index a202f9a0303b..7b02a26db0fe 100644
--- a/pkgs/development/beam-modules/build-rebar3.nix
+++ b/pkgs/development/beam-modules/build-rebar3.nix
@@ -6,6 +6,7 @@
   rebar3WithPlugins,
   rebarDevendorPatchHook,
 
+  cacert,
   libyaml,
   openssl,
 
@@ -86,5 +87,10 @@ lib.extendMkDerivation {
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
