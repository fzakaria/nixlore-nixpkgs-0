From: "Kuurama" <74458092+Kuurama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/14] jetbrains: bump dotnet version to 10
Date: Wed, 31 Dec 2025 10:33:27 +0000
Message-ID: <475552.patch.9b646d8b53d9@nixpkgs.nixlore.dev>
In-Reply-To: <475552@nixpkgs.nixlore.dev>
References: <475552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475552/commits/9b646d8b53d92d9b75df48278fa1012a72a6f51c
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes issues when the IDE expect .net 10 assemblies in it's toolsets:
```System.IO.FileNotFoundException: Could not load file or assembly 'System.Collections.Immutable, Version=10.0.0.0, Culture=neutral, PublicKeyToken=b03f5f7f11d50a3a'. The system cannot find the file specified.```

(cherry picked from commit ad4649cfed21dc4539656ce76cc32f46c2f4e31a)
---
 pkgs/applications/editors/jetbrains/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/jetbrains/default.nix b/pkgs/applications/editors/jetbrains/default.nix
index a1230f66d418..2994e787f57c 100644
--- a/pkgs/applications/editors/jetbrains/default.nix
+++ b/pkgs/applications/editors/jetbrains/default.nix
@@ -46,7 +46,7 @@ let
 
   products = versions.${system} or (throw "Unsupported system: ${system}");
 
-  dotnet-sdk = dotnetCorePackages.sdk_9_0-source;
+  dotnet-sdk = dotnetCorePackages.sdk_10_0-source;
 
   package = if stdenv.hostPlatform.isDarwin then ./bin/darwin.nix else ./bin/linux.nix;
   mkJetBrainsProductCore = callPackage package { inherit vmopts; };
