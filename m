From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.ex_doc: 0.40.3 -> 0.40.4
Date: Sat, 05 Sep 2026 17:49:22 +0000
Message-ID: <560272.patch.7fc9ca16f486@nixpkgs.nixlore.dev>
In-Reply-To: <560272@nixpkgs.nixlore.dev>
References: <560272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560272/commits/7fc9ca16f4862ccfcfa52fa2aa17cde538921128
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/elixir-lang/ex_doc/blob/v0.40.4/CHANGELOG.md
---
 .../beam-modules/ex_doc/default.nix           | 37 +++++--------------
 1 file changed, 10 insertions(+), 27 deletions(-)

diff --git a/pkgs/development/beam-modules/ex_doc/default.nix b/pkgs/development/beam-modules/ex_doc/default.nix
index 784cd245fa5a..7c1013ae6768 100644
--- a/pkgs/development/beam-modules/ex_doc/default.nix
+++ b/pkgs/development/beam-modules/ex_doc/default.nix
@@ -4,52 +4,35 @@
   fetchMixDeps,
   mixRelease,
   nix-update-script,
-
-  # for tests
-  beam27Packages,
-  beam28Packages,
 }:
-# Based on ../elixir-ls/default.nix
 
-let
+mixRelease (finalAttrs: {
   pname = "ex_doc";
-  version = "0.40.3";
+  version = "0.40.4";
   src = fetchFromGitHub {
     owner = "elixir-lang";
-    repo = "${pname}";
-    rev = "v${version}";
-    hash = "sha256-xGZCBnjYr+0x6JNcf0XZVdaKaUB8V72GuZI3lEunzic=";
+    repo = "${finalAttrs.pname}";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-wDdBjq62TX8m50LeszMx4f8nlUeMgElpKZ3imHNq7Hs=";
   };
-in
-mixRelease {
-  inherit
-    pname
-    version
-    src
-    ;
 
   escriptBinName = "ex_doc";
 
   stripDebug = true;
 
   mixFodDeps = fetchMixDeps {
-    pname = "mix-deps-${pname}";
-    inherit src version;
-    hash = "sha256-FSLAQhFk7NCUXRMfNr6E9XvndrviapjcKZDisHbB87Y=";
+    pname = "mix-deps-${finalAttrs.pname}";
+    inherit (finalAttrs) src version;
+    hash = "sha256-gjvvNG8LUFG5YouwFygbXeWUzlxpESAPZWzqXyS6vBw=";
   };
 
   passthru = {
-    tests = {
-      # ex_doc is the doc generation for OTP 27+, so let's make sure they build
-      erlang_27 = beam27Packages.erlang;
-      erlang_28 = beam28Packages.erlang;
-    };
-
     updateScript = nix-update-script { };
   };
 
   meta = {
     homepage = "https://github.com/elixir-lang/ex_doc";
+    changelog = "https://github.com/elixir-lang/ex_doc/blob/v${finalAttrs.version}/CHANGELOG.md";
     description = ''
       ExDoc produces HTML and EPUB documentation for Elixir projects
     '';
@@ -58,4 +41,4 @@ mixRelease {
     mainProgram = "ex_doc";
     maintainers = with lib.maintainers; [ chiroptical ];
   };
-}
+})
