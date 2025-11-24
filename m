From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ocamlPackages.lwt-watcher: small cleaning
Date: Mon, 24 Nov 2025 04:12:45 +0000
Message-ID: <464458.patch.e2e4a9f01fdb@nixpkgs.nixlore.dev>
In-Reply-To: <464458@nixpkgs.nixlore.dev>
References: <464458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464458/commits/e2e4a9f01fdbeda786e837bc7a24be8c3a6768af
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/lwt-watcher/default.nix | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/ocaml-modules/lwt-watcher/default.nix b/pkgs/development/ocaml-modules/lwt-watcher/default.nix
index 02bfc43abc5b..27a64c186efd 100644
--- a/pkgs/development/ocaml-modules/lwt-watcher/default.nix
+++ b/pkgs/development/ocaml-modules/lwt-watcher/default.nix
@@ -5,18 +5,16 @@
   lwt,
 }:
 
-buildDunePackage rec {
+buildDunePackage (finalAttrs: {
   pname = "lwt-watcher";
   version = "0.2";
   src = fetchFromGitLab {
     owner = "nomadic-labs";
-    repo = pname;
-    rev = "v${version}";
+    repo = "lwt-watcher";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-35Z73bSzEEgTabNH2cD9lRdDczsyIMZR2ktyKx4aN9k=";
   };
 
-  useDune2 = true;
-
   propagatedBuildInputs = [
     lwt
   ];
@@ -28,4 +26,4 @@ buildDunePackage rec {
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.ulrikstrid ];
   };
-}
+})
