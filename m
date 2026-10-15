From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystalline: 0.18.0 -> 0.20.0
Date: Thu, 15 Oct 2026 01:42:28 +0000
Message-ID: <574217.patch.b0caedfe8cec@nixpkgs.nixlore.dev>
In-Reply-To: <574217@nixpkgs.nixlore.dev>
References: <574217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574217/commits/b0caedfe8ceca7570fa3f460dd1e8bd99d1fbcc9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/elbywan/crystalline/compare/v0.18.0...v0.20.0
---
 .../language-servers/crystalline/default.nix     |  6 +++---
 .../language-servers/crystalline/shards.nix      | 16 +++-------------
 2 files changed, 6 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/tools/language-servers/crystalline/default.nix b/pkgs/development/tools/language-servers/crystalline/default.nix
index c9405e54e660..92d348d4479f 100644
--- a/pkgs/development/tools/language-servers/crystalline/default.nix
+++ b/pkgs/development/tools/language-servers/crystalline/default.nix
@@ -8,12 +8,12 @@
 }:
 
 let
-  version = "0.18.0";
+  version = "0.20.0";
   src = fetchFromGitHub {
     owner = "elbywan";
     repo = "crystalline";
     tag = "v${version}";
-    hash = "sha256-Z5qVm1ovhMUccS9KSp8i7UowxxgEr9OvnJRYREaNmnM=";
+    hash = "sha256-YT7CPTPUf5OyidRwX5o9ywb/X0lR+ORR6emLAvjhkAY=";
   };
 in
 crystal.buildCrystalPackage {
@@ -31,7 +31,7 @@ crystal.buildCrystalPackage {
   env.LLVM_CONFIG = lib.getExe' (lib.getDev llvmPackages.llvm) "llvm-config";
 
   preConfigure = ''
-    substituteInPlace "./src/crystalline/main.cr" \
+    substituteInPlace "./src/crystalline/version.cr" \
       --replace-fail '`shards version #{__DIR__}`' '"${version}"' \
       --replace-fail 'system("git rev-parse --short HEAD || echo unknown").stringify' '"${src.rev}"'
   '';
diff --git a/pkgs/development/tools/language-servers/crystalline/shards.nix b/pkgs/development/tools/language-servers/crystalline/shards.nix
index b0aec75192d6..b628ae9ea016 100644
--- a/pkgs/development/tools/language-servers/crystalline/shards.nix
+++ b/pkgs/development/tools/language-servers/crystalline/shards.nix
@@ -1,22 +1,12 @@
 {
-  "bisect" = {
-    url = "https://github.com/spider-gazelle/bisect.git";
-    rev = "v1.2.1";
-    sha256 = "1ddz7fag1l65m6g0vw6xa96yv00rdwjj2z69k26rvyz37qk9ccqg";
-  };
   "lsp" = {
     url = "https://github.com/elbywan/crystal-lsp.git";
-    rev = "v0.1.2";
-    sha256 = "0knw8xaq3ssyb34w77a390j79m4w6bks5hlwr8m8fci2gq9a0r6z";
-  };
-  "priority-queue" = {
-    url = "https://github.com/spider-gazelle/priority-queue.git";
-    rev = "v1.0.1";
-    sha256 = "1rkppd8win4yalxcvsxikqcq6sw0npdqjajqbj57m78bzlxpyjv6";
+    rev = "v0.1.3";
+    sha256 = "03w45646n6glk8hw3mfy549b3bnpjzlmd6ycivqv7kqm7q3kafgf";
   };
   "sentry" = {
     url = "https://github.com/samueleaton/sentry.git";
-    rev = "e448ce83486f99ef016c311e10ec0cac805cded3";
+    rev = "v0.5.0";
     sha256 = "13yp7805xpd605jpfpb3srqb0psy25w7n6x9mpkcyvzhqmpnpfyq";
   };
 }
