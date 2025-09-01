From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: roslyn-ls
Date: Mon, 01 Sep 2025 23:17:25 +0000
Message-ID: <438429.c3243373523@nixpkgs.nixlore.dev>
In-Reply-To: <438429@nixpkgs.nixlore.dev>
References: <438429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/438429#issuecomment-3243373523
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's probably the dotnet 10 preview 7 update that broke it, but it isn't building reliably on hydra right now anyway (#431811).

I think the sdk update and the last roslyn-ls change got merged almost at the same time and weren't tested together.

It's much quicker to build if you use the binary sdk like:

```
diff --git a/pkgs/by-name/ro/roslyn-ls/package.nix b/pkgs/by-name/ro/roslyn-ls/package.nix
index 87ec6e89e5e5..410004db6dc3 100644
--- a/pkgs/by-name/ro/roslyn-ls/package.nix
+++ b/pkgs/by-name/ro/roslyn-ls/package.nix
@@ -15,7 +15,7 @@ let
   pname = "roslyn-ls";
   dotnet-sdk =
     with dotnetCorePackages;
-    sdk_10_0
+    sdk_10_0-bin
     // {
       inherit
         (combinePackages [
@@ -27,7 +27,7 @@ let
         ;
     };
   # need sdk on runtime as well
-  dotnet-runtime = dotnetCorePackages.sdk_10_0;
+  dotnet-runtime = dotnetCorePackages.sdk_10_0-bin;
   rid = dotnetCorePackages.systemToDotnetRid stdenvNoCC.targetPlatform.system;
 
   project = "Microsoft.CodeAnalysis.LanguageServer";
```

I'm just taking a look at it now.
