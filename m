From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _1oom: 1.11.8 -> 1.11.9, update source
Date: Fri, 10 Jul 2026 17:07:31 +0000
Message-ID: <540435.patch.a3d4ab706b5c@nixpkgs.nixlore.dev>
In-Reply-To: <540435@nixpkgs.nixlore.dev>
References: <540435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540435/commits/a3d4ab706b5c6c2bd20f12ac3a90cffb9f44ecd1
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 pkgs/by-name/_1/_1oom/package.nix | 19 +++++++++----------
 1 file changed, 9 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/_1/_1oom/package.nix b/pkgs/by-name/_1/_1oom/package.nix
index 353a3813eb69..96e1c4c3d1c8 100644
--- a/pkgs/by-name/_1/_1oom/package.nix
+++ b/pkgs/by-name/_1/_1oom/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitHub,
+  fetchgit,
   gitUpdater,
   autoreconfHook,
   allegro,
@@ -14,18 +14,17 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "1oom";
-  version = "1.11.8";
+  version = "1.11.9";
 
   outputs = [
     "out"
     "doc"
   ];
 
-  src = fetchFromGitHub {
-    owner = "1oom-fork";
-    repo = "1oom";
+  src = fetchgit {
+    url = "https://git@git.sourcecraft.dev/fork1oom/1oom.git";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y29Xc8ylXhpQO7dDl7z7XC7+RB4UOIRksZ8RtfaCiEc=";
+    hash = "sha256-tU396z/7qpnhDEFqj/S55e/zeXa5jZFUi2VG3O6SJdY=";
   };
 
   nativeBuildInputs = [
@@ -42,19 +41,19 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
   enableParallelBuilding = true;
 
   postInstall = ''
-    install -d $doc/share/doc/1oom
-    install -t $doc/share/doc/1oom \
+    install -Dm644 -t $doc/share/doc/1oom \
       HACKING NEWS PHILOSOPHY README.md doc/*.txt
   '';
 
   passthru.updateScript = gitUpdater { rev-prefix = "v"; };
 
   meta = {
-    homepage = "https://github.com/1oom-fork/1oom";
-    changelog = "https://github.com/1oom-fork/1oom/releases/tag/v${finalAttrs.version}";
+    homepage = "https://fork1oom.sourcecraft.site/";
+    changelog = "https://sourcecraft.dev/fork1oom/1oom/releases/v${finalAttrs.version}";
     description = "Master of Orion (1993) game engine recreation; a more updated fork";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
