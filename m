From: "thesn10" <38666407+thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.{elm-doc-preview,elm-graphql}: fix build with elm 0.19.2
Date: Sun, 08 Nov 2026 11:15:02 +0000
Message-ID: <584907.patch.0c012969ba9d@nixpkgs.nixlore.dev>
In-Reply-To: <584907@nixpkgs.nixlore.dev>
References: <584907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584907/commits/0c012969ba9d6a64fc788a6be57eb5e92374a014
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 .../compilers/elm/packages/elm-doc-preview/default.nix       | 5 +++++
 .../compilers/elm/packages/elm-graphql/default.nix           | 3 +++
 2 files changed, 8 insertions(+)

diff --git a/pkgs/development/compilers/elm/packages/elm-doc-preview/default.nix b/pkgs/development/compilers/elm/packages/elm-doc-preview/default.nix
index 2cfd1af69308..cbcc29a60ac2 100644
--- a/pkgs/development/compilers/elm/packages/elm-doc-preview/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-doc-preview/default.nix
@@ -16,6 +16,11 @@ buildNpmPackage (finalAttrs: {
     hash = "sha256-nkmNp8oXaGQH8ES69ci+/flhvgtLM/vdiBvOqWA3pZ0=";
   };
 
+  postPatch = ''
+    substituteInPlace elm.json \
+      --replace-fail '"elm-version": "0.19.1"' '"elm-version": "0.19.2"'
+  '';
+
   npmDepsHash = "sha256-mGDXhPU2dwTwbJZPi5tUoSMTmzauHBBU1QN2IyZ1YBA=";
 
   nativeBuildInputs = [
diff --git a/pkgs/development/compilers/elm/packages/elm-graphql/default.nix b/pkgs/development/compilers/elm/packages/elm-graphql/default.nix
index bc42fb79eb92..f065f1a77375 100644
--- a/pkgs/development/compilers/elm/packages/elm-graphql/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-graphql/default.nix
@@ -19,6 +19,9 @@ buildNpmPackage (finalAttrs: {
   postPatch = ''
     substituteInPlace package.json \
       --replace-fail "elm-tooling install" "true"
+
+    substituteInPlace generator/elm.json \
+      --replace-fail '"elm-version": "0.19.1"' '"elm-version": "0.19.2"'
   '';
 
   npmDepsHash = "sha256-Fx0ylqXHdu48mZSMtedyLyb4+Ssn4DrQ34pTJAy2x7c=";
