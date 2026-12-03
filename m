From: "Polyfloyd" <floyd@polyfloyd.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] joker: 1.5.8 -> 1.10.0 (#580530)
Date: Thu, 03 Dec 2026 20:24:50 +0000
Message-ID: <597197.patch.cebcb43516ae@nixpkgs.nixlore.dev>
In-Reply-To: <597197@nixpkgs.nixlore.dev>
References: <597197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597197/commits/cebcb43516ae9ea1e196f169931d0181b20cf21f
X-GitHub-Login: polyfloyd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/jo/joker/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/jo/joker/package.nix b/pkgs/by-name/jo/joker/package.nix
index 1a569a90a1c1..e2fa18d46658 100644
--- a/pkgs/by-name/jo/joker/package.nix
+++ b/pkgs/by-name/jo/joker/package.nix
@@ -6,19 +6,23 @@
 
 buildGoModule (finalAttrs: {
   pname = "joker";
-  version = "1.5.8";
+  version = "1.10.0";
 
   src = fetchFromGitHub {
     rev = "v${finalAttrs.version}";
     owner = "candid82";
     repo = "joker";
-    sha256 = "sha256-srBJiCqxNGfLZCxVHH6Mjs3Ht7Boy64qmPjr2+l/l1I=";
+    sha256 = "sha256-IiGDfOeKCzBT4z6iYo2Uj8pqJAVD1Fyr0PIv/cETrXQ=";
   };
 
-  vendorHash = "sha256-yH8QVzliAFZlOvprfdh/ClCWK2/7F96f0yLWvuAhGY8=";
+  vendorHash = "sha256-KR6ESA9xH8bxjSR9rvJuIy4JYmQ3wctYYuK3xu/gTCI=";
 
   doCheck = false;
 
+  # goModules inherits preBuild and GOFLAGS=-mod=vendor, so `go generate` would run in vendor
+  # mode before vendor/ exists and fail with "inconsistent vendoring"
+  overrideModAttrs = _: { preBuild = ""; };
+
   preBuild = ''
     go generate ./...
   '';
