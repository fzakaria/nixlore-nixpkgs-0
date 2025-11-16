From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dotnetCorePackages.dotnet_{8..10}.packages: init as recursed set
Date: Sun, 16 Nov 2025 19:50:44 +0000
Message-ID: <462339.patch.6f26190a48e4@nixpkgs.nixlore.dev>
In-Reply-To: <462339@nixpkgs.nixlore.dev>
References: <462339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462339/commits/6f26190a48e412664f2a12b3d07cf4e222fd8bcb
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages are exposed in the sdk via passthru.packages, but aren't
in the binary cache.  This makes them reachable.
---
 pkgs/development/compilers/dotnet/packages.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/packages.nix b/pkgs/development/compilers/dotnet/packages.nix
index 10f06dcec0e5..d35fd57145b3 100644
--- a/pkgs/development/compilers/dotnet/packages.nix
+++ b/pkgs/development/compilers/dotnet/packages.nix
@@ -249,4 +249,8 @@ in
     aspnetcore
     ;
 
+  packages = lib.recurseIntoAttrs (
+    # recursion can't handle . in the attribute names
+    lib.genAttrs' packages (p: lib.nameValuePair (lib.replaceString "." "-" p.pname) p)
+  );
 }
