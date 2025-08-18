From: "Asherah Connor" <ashe@kivikakk.ee>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] buildRebar3: add erlangDeterministicBuilds
Date: Mon, 18 Aug 2025 11:51:19 +0000
Message-ID: <434713.patch.bccaba9e26dd@nixpkgs.nixlore.dev>
In-Reply-To: <434713@nixpkgs.nixlore.dev>
References: <434713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434713/commits/bccaba9e26dd936fab88777155f57aee0d1ee41c
X-GitHub-Login: kivikakk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation is similar to (and implementation taken partly from)
#271288 --- some rebar3-compiled `.beam` files contain debug information
exposing references to `.hrl` files from the Erlang distribution it
was compiled with.  This results in unnecessary store references.

See also #423588's change to Elixir's `generic-builder.nix` where the
same option is used when building to avoid the same issue.
---
 pkgs/development/beam-modules/build-rebar3.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
index 210235ee7349..28e77449f05f 100644
--- a/pkgs/development/beam-modules/build-rebar3.nix
+++ b/pkgs/development/beam-modules/build-rebar3.nix
@@ -21,6 +21,11 @@
   buildPhase ? null,
   configurePhase ? null,
   meta ? { },
+  erlangCompilerOptions ? [ ],
+  # Deterministic Erlang builds remove full system paths from debug information
+  # among other things to keep builds more reproducible. See their docs for more:
+  # https://www.erlang.org/doc/man/compile
+  erlangDeterministicBuilds ? true,
   ...
 }@attrs:
 
@@ -64,6 +69,12 @@ let
 
         inherit src;
 
+        ERL_COMPILER_OPTIONS =
+          let
+            options = erlangCompilerOptions ++ lib.optionals erlangDeterministicBuilds [ "deterministic" ];
+          in
+          "[${lib.concatStringsSep "," options}]";
+
         # stripping does not have any effect on beam files
         # it is however needed for dependencies with NIFs
         # false is the default but we keep this for readability
