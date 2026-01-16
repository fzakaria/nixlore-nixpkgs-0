From: "David McFarland" <corngood@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] dotnetCorePackages.dotnet_10.packages: add NativeAOT package
Date: Fri, 16 Jan 2026 14:18:28 +0000
Message-ID: <480711.patch.62a2814e51a9@nixpkgs.nixlore.dev>
In-Reply-To: <480711@nixpkgs.nixlore.dev>
References: <480711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480711/commits/62a2814e51a9e705b0507294d6d3586bf3a78a40
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This packages is already included with the binary SDK.

(cherry picked from commit 90222ce4d43311f6556eae266766e09c2ea18553)
---
 pkgs/development/compilers/dotnet/packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/dotnet/packages.nix b/pkgs/development/compilers/dotnet/packages.nix
index e805dfa9fea2..2f110ab568d5 100644
--- a/pkgs/development/compilers/dotnet/packages.nix
+++ b/pkgs/development/compilers/dotnet/packages.nix
@@ -114,6 +114,9 @@ let
       (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetHost" runtime.version)
       (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetHostPolicy" runtime.version)
       (mkPackage "runtime.${targetRid}.Microsoft.NETCore.DotNetHostResolver" runtime.version)
+    ]
+    ++ lib.optionals (lib.versionAtLeast runtime.version "10") [
+      (mkPackage "Microsoft.NETCore.App.Runtime.NativeAOT.${targetRid}" runtime.version)
     ];
   };
 
