From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] beamPackages.rebar3Relx: enable __structuredAttrs and strictDeps
Date: Fri, 28 Aug 2026 18:58:22 +0000
Message-ID: <557472.patch.96ecc47df0fc@nixpkgs.nixlore.dev>
In-Reply-To: <557472@nixpkgs.nixlore.dev>
References: <557472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557472/commits/96ecc47df0fc074780226fd2c42403af29d17988
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: Claude Opus 5 (1M context) <noreply@anthropic.com>
---
 .../development/beam-modules/rebar3-release.nix | 17 +++++++++--------
 1 file changed, 9 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/beam-modules/rebar3-release.nix b/pkgs/development/beam-modules/rebar3-release.nix
index 27ce041c8797..d37986990040 100644
--- a/pkgs/development/beam-modules/rebar3-release.nix
+++ b/pkgs/development/beam-modules/rebar3-release.nix
@@ -59,14 +59,15 @@ let
 
         inherit version pname;
 
-        buildInputs =
-          buildInputs
-          ++ [
-            erlang
-            rebar3
-            openssl
-          ]
-          ++ beamDeps;
+        nativeBuildInputs = (attrs.nativeBuildInputs or [ ]) ++ [
+          erlang
+          rebar3
+        ];
+
+        buildInputs = buildInputs ++ [ openssl ] ++ beamDeps;
+
+        __structuredAttrs = true;
+        strictDeps = true;
 
         # ensure we strip any native binaries (eg. NIFs, ports)
         stripDebugList = lib.optional (releaseType == "release") "rel";
