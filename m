From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.buildMix,buildRebar3: merge args.env with builder env
Date: Fri, 27 Mar 2026 03:42:48 +0000
Message-ID: <503941.patch.922a9d65f440@nixpkgs.nixlore.dev>
In-Reply-To: <503941@nixpkgs.nixlore.dev>
References: <503941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503941/commits/922a9d65f440d91557501992745759cf34278109
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-mix.nix    | 3 ++-
 pkgs/development/beam-modules/build-rebar3.nix | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/beam-modules/build-mix.nix b/pkgs/development/beam-modules/build-mix.nix
index 52c0ce1ad1f8..1994f89f3ef1 100644
--- a/pkgs/development/beam-modules/build-mix.nix
+++ b/pkgs/development/beam-modules/build-mix.nix
@@ -57,7 +57,8 @@ lib.extendMkDerivation {
 
         # some hooks need name-version, but we've overridden name above for the nix package
         beamModuleName = args.name;
-      };
+      }
+      // (args.env or { });
 
       __darwinAllowLocalNetworking = true;
 
diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
index 11b1c8b44e52..1145905996bc 100644
--- a/pkgs/development/beam-modules/build-rebar3.nix
+++ b/pkgs/development/beam-modules/build-rebar3.nix
@@ -67,7 +67,8 @@ lib.extendMkDerivation {
           "[${lib.concatStringsSep "," options}]";
 
         beamModuleName = args.name;
-      };
+      }
+      // (args.env or { });
 
       setupHook = writeText "setupHook.sh" ''
         addToSearchPath ERL_LIBS "$1/lib/erlang/lib/"
