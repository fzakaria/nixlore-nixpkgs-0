From: "Nader Hajlaoui" <hajlaoui.nader@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghw: 0.23.0 -> 0.27.0
Date: Tue, 01 Dec 2026 13:29:01 +0000
Message-ID: <596105.patch.55809bf7ce8e@nixpkgs.nixlore.dev>
In-Reply-To: <596105@nixpkgs.nixlore.dev>
References: <596105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596105/commits/55809bf7ce8e39162ed881591450302c0ac281fe
X-GitHub-Login: naderhaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghw/package.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gh/ghw/package.nix b/pkgs/by-name/gh/ghw/package.nix
index 3fc21704a0d1..f0c1eed8d0b0 100644
--- a/pkgs/by-name/gh/ghw/package.nix
+++ b/pkgs/by-name/gh/ghw/package.nix
@@ -6,17 +6,19 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ghw";
-  version = "0.23.0";
+  version = "0.27.0";
 
   src = fetchFromGitHub {
     owner = "jaypipes";
     repo = "ghw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-olMKS+Bb+YK43I23zvxCp9XFkknwvqXorrYVlVomL+o=";
+    hash = "sha256-zGlXYiH7aKz8ECCMejuEGaByVesX3UK0zKBXSUkN9sk=";
   };
-  vendorHash = "sha256-REgtByhTlYQ3XyYleWAcrCymIWtWmltjx21tr2mtF7k=";
 
-  subPackages = [ "cmd/..." ];
+  proxyVendor = true;
+  vendorHash = "sha256-N8AUTt4GXphxr3NHUZpS1sf6CVHH1UXADJbwwS736oc=";
+
+  subPackages = [ "cmd/ghwc" ];
   doCheck = false; # wants to read from /sys and other places not allowed
 
   passthru.updateScript = nix-update-script { };
