From: "Lucas Ransan" <lucas@ransan.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] ocamlPackages.frama-c-luncov: 0.2.4 -> 0.2.4-unstable-2025-11-24
Date: Thu, 23 Apr 2026 21:46:29 +0000
Message-ID: <512924.patch.33b99df1a89e@nixpkgs.nixlore.dev>
In-Reply-To: <512924@nixpkgs.nixlore.dev>
References: <512924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512924/commits/33b99df1a89e97b4afa071b951e4953e7cbaf3f6
X-GitHub-Login: luc65r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/frama-c-luncov/default.nix       | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/ocaml-modules/frama-c-luncov/default.nix b/pkgs/development/ocaml-modules/frama-c-luncov/default.nix
index 16ccfc348e7d..ba4591729be4 100644
--- a/pkgs/development/ocaml-modules/frama-c-luncov/default.nix
+++ b/pkgs/development/ocaml-modules/frama-c-luncov/default.nix
@@ -2,7 +2,7 @@
   lib,
   buildDunePackage,
   dune-site,
-  fetchzip,
+  fetchFromGitLab,
   frama-c,
   menhir,
   unionFind,
@@ -11,11 +11,15 @@
 
 buildDunePackage (finalAttrs: {
   pname = "frama-c-luncov";
-  version = "0.2.4";
+  version = "0.2.4-unstable-2025-11-24";
 
-  src = fetchzip {
-    url = "https://git.frama-c.com/pub/ltest/luncov/-/archive/${finalAttrs.version}/luncov-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-E7zzm9qs34V+sRHElpe1JKHjeyXGALXVj1DNMVzlWn0=";
+  src = fetchFromGitLab {
+    group = "pub";
+    owner = "ltest";
+    repo = "luncov";
+    domain = "git.frama-c.com";
+    rev = "76b14a41ae9e5eacb90649cb1401a75e37a61d52"; # latest commit from stable/germanium branch
+    hash = "sha256-dp693isevR4N4V/3FZ1lnbw0xjR+CuAK8BD/Bwvny0E";
   };
 
   nativeBuildInputs = [
