From: "Boris Nagaev" <bnagaev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightning-terminal: 0.17.6 -> 0.17.11
Date: Mon, 16 Nov 2026 21:19:26 +0000
Message-ID: <589176.patch.0dbb40a9e3e9@nixpkgs.nixlore.dev>
In-Reply-To: <589176@nixpkgs.nixlore.dev>
References: <589176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589176/commits/0dbb40a9e3e97682ad1f94d3a6da90877562cbf2
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightning-terminal/package.nix | 15 ++++-----------
 1 file changed, 4 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/li/lightning-terminal/package.nix b/pkgs/by-name/li/lightning-terminal/package.nix
index 0d1467e57048..8d4d2ea396e5 100644
--- a/pkgs/by-name/li/lightning-terminal/package.nix
+++ b/pkgs/by-name/li/lightning-terminal/package.nix
@@ -23,12 +23,12 @@
 
 buildGoModule rec {
   pname = "lightning-terminal";
-  version = "0.17.6";
+  version = "0.17.11";
   src = fetchFromGitHub {
     owner = "lightninglabs";
     repo = "lightning-terminal";
     tag = "v${version}";
-    hash = "sha256-aERM4ffQg64CI9kVjIhE3ZUlYvg/m3EU/tujdQ88yPo=";
+    hash = "sha256-C/D9K1kxJ3BIj+O3DhUqtsGl3g0bj2eAUg6L3oPzUTM=";
     leaveDotGit = true;
     # Populate values that require us to use git.
     postFetch = ''
@@ -41,7 +41,7 @@ buildGoModule rec {
     '';
   };
 
-  vendorHash = "sha256-HpyDI1NScVnmr7J/0un7zbJ2E1Mlhhl3PbzL9qXHM5o=";
+  vendorHash = "sha256-DLU2pRlWH80EtjsW7ws7ais6WNlOd+kDINj/PijWFBU=";
 
   buildInputs = [ lightning-app ];
   postUnpack = ''
@@ -171,16 +171,9 @@ buildGoModule rec {
     version = "0.0.1";
     yarnOfflineCache = fetchYarnDeps {
       yarnLock = "${src}/app/yarn.lock";
-      hash = "sha256-zi80wfyvtVGtql9tO5m5BZ/I0sECzp6akvDoBBDLn+M=";
+      hash = "sha256-1Rs6Eq7WRFi5tOSwlMNGpG6TgzYzcuQnifGyAuqXdjI=";
     };
 
-    # Remove this command from package.json. It requires Git and it is not
-    # really needed.
-    postPatch = ''
-      substituteInPlace package.json \
-        --replace '"postbuild": "git restore build/.gitkeep",' ' '
-    '';
-
     nativeBuildInputs = [
       nodejs
       yarn
