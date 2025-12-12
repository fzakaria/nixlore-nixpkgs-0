From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildRebar3: copy src for use in mix deps
Date: Fri, 12 Dec 2025 14:39:31 +0000
Message-ID: <470162.patch.c05324bf11c6@nixpkgs.nixlore.dev>
In-Reply-To: <470162@nixpkgs.nixlore.dev>
References: <470162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470162/commits/c05324bf11c6c8c8f976538b34267a49676bae0f
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/beam-modules/build-rebar3.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/beam-modules/build-rebar3.nix b/pkgs/development/beam-modules/build-rebar3.nix
index 77b40461f80e..f59856953af4 100644
--- a/pkgs/development/beam-modules/build-rebar3.nix
+++ b/pkgs/development/beam-modules/build-rebar3.nix
@@ -89,6 +89,14 @@ let
         ''
         + postPatch;
 
+        preConfigure = ''
+          # Copy the source so it can be used by mix projects
+          # do this before building to avoid build artifacts but after patching
+          # to include any modifications
+          mkdir -p $out/src
+          cp -r "." "$out/src"
+        '';
+
         buildPhase = ''
           runHook preBuild
           HOME=. rebar3 bare compile --paths "."
