From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] protoc-gen-go-ttrpc: 1.2.8 -> 1.2.10
Date: Wed, 11 Nov 2026 09:09:57 +0000
Message-ID: <586626.patch.0623a5d406a8@nixpkgs.nixlore.dev>
In-Reply-To: <586626@nixpkgs.nixlore.dev>
References: <586626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586626/commits/0623a5d406a8f9c262017a261ae4ad8695fcb4b0
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

protoc-gen-gogottrpc was removed upstream.

Changelog: https://github.com/containerd/ttrpc/releases/tag/v1.2.10
---
 pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix b/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix
index 94e73cc450ba..1f253a76c36b 100644
--- a/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix
+++ b/pkgs/by-name/pr/protoc-gen-go-ttrpc/package.nix
@@ -6,22 +6,19 @@
 
 buildGoModule (finalAttrs: {
   pname = "protoc-gen-go-ttrpc";
-  version = "1.2.8";
+  version = "1.2.10";
 
   src = fetchFromGitHub {
     owner = "containerd";
     repo = "ttrpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-B7tEuRHBMzZZ7NZ3zliFpXqtZcApDEYz6T4ZHzd4bD0=";
+    hash = "sha256-exDaw/hfisqEBJVuUZiOXoXiX3477Y66oaQ9UsNGLoo=";
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-fDq1lYp1JB5CQUOQcM1KCO0W1d37u3x22MSJCzUCYdE=";
+  vendorHash = "sha256-78pZHRAdvl0ZQib4GVEsgLWZIfgSpneRh+Qh5xd6/ZY=";
 
-  subPackages = [
-    "cmd/protoc-gen-go-ttrpc"
-    "cmd/protoc-gen-gogottrpc"
-  ];
+  subPackages = [ "cmd/protoc-gen-go-ttrpc" ];
 
   env.CGO_ENABLED = 0;
   ldflags = [
