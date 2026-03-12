From: "nat" <nat@nekopon.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] defuddle-cli: 0.6.4 -> 0.17.0
Date: Thu, 12 Mar 2026 20:45:13 +0000
Message-ID: <499369.patch.e206f4db18c2@nixpkgs.nixlore.dev>
In-Reply-To: <499369@nixpkgs.nixlore.dev>
References: <499369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499369/commits/e206f4db18c27c57522d66b2aa4824ff82ee2149
X-GitHub-Login: surfaceflinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/defuddle-cli/package.nix | 18 +++++++++++-------
 1 file changed, 11 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/de/defuddle-cli/package.nix b/pkgs/by-name/de/defuddle-cli/package.nix
index 85bbbb4b2c24..9558f99ed414 100644
--- a/pkgs/by-name/de/defuddle-cli/package.nix
+++ b/pkgs/by-name/de/defuddle-cli/package.nix
@@ -1,28 +1,32 @@
 {
   buildNpmPackage,
   fetchFromGitHub,
-  gitUpdater,
   lib,
+  nix-update-script,
 }:
 
 buildNpmPackage rec {
   pname = "defuddle-cli";
-  version = "0.6.4";
+  version = "0.17.0";
 
   src = fetchFromGitHub {
     owner = "kepano";
-    repo = "defuddle-cli";
+    repo = "defuddle";
     tag = version;
-    hash = "sha256-28XmpFKzBKNhRkPOGaacJVw8hjQUZq2nwuR0vNo8aW0=";
+    hash = "sha256-w1V2xdaE8Htl6NeDyfKLFHOt3UEUuI4eBPW433qD1WI=";
   };
 
-  npmDepsHash = "sha256-rRo+ty/E09OS+cWDnKQkROEdDc0hiB5g1h/+NbJe+/M=";
+  npmDepsHash = "sha256-D+Gn9Dcc+YNeRonnKjEcp3BzpxIdwy7J4lJvxefJSvs=";
 
-  passthru.updateScript = gitUpdater { };
+  # jsdom is both a peerDependency and devDependency; pruning
+  # devDependencies removes it, but the CLI needs it at runtime.
+  dontNpmPrune = true;
+
+  passthru.updateScript = nix-update-script { };
 
   meta = {
     description = "Command line utility to extract clean html, markdown and metadata from web pages";
-    homepage = "https://github.com/kepano/defuddle-cli";
+    homepage = "https://github.com/kepano/defuddle";
     license = lib.licenses.mit;
     mainProgram = "defuddle";
     maintainers = with lib.maintainers; [ surfaceflinger ];
