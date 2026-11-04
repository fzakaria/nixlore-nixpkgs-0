From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] emhash: 1.1.0 -> 1.3.0
Date: Wed, 04 Nov 2026 22:17:07 +0000
Message-ID: <583342.patch.51c46cefc69a@nixpkgs.nixlore.dev>
In-Reply-To: <583342@nixpkgs.nixlore.dev>
References: <583342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583342/commits/51c46cefc69a793155b7297b57ea63922a95c822
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emhash/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/em/emhash/package.nix b/pkgs/by-name/em/emhash/package.nix
index f1fdf4641f1b..e10df241c0e6 100644
--- a/pkgs/by-name/em/emhash/package.nix
+++ b/pkgs/by-name/em/emhash/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "emhash";
-  version = "1.1.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "ktprime";
     repo = "emhash";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+oJIJvtphPHXPbmRquHRV9KkI61qwuGjJw3O1hpzwIw=";
+    hash = "sha256-qBKAC+bL7WkqihRqDbgScbHedUOIOEDlEhdRaY3mugo=";
   };
 
   strictDeps = true;
@@ -24,9 +24,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   cmakeFlags = [
-    # By default, it will try to build the benchmark suite,
+    # By default, it will try to build various targets,
     # but we only care about the headers copied by the install target.
     "-DWITH_BENCHMARKS=Off"
+    "-DWITH_EXAMPLES=Off"
   ];
 
   passthru.updateScript = nix-update-script { };
