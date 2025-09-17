From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: dotnetCorePackages.dotnet_10.vmr
Date: Wed, 17 Sep 2025 13:50:19 +0000
Message-ID: <431811.c3303104653@nixpkgs.nixlore.dev>
In-Reply-To: <431811@nixpkgs.nixlore.dev>
References: <431811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431811#issuecomment-3303104653
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to a core-dump, output from strace might be useful.  I'm thinking:

```
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index d9fea00ac495..3189c3cf67d3 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -29,6 +29,7 @@
   unzip,
   yq,
   installShellFiles,
+  strace,
 
   baseName ? "dotnet",
   bootstrapSdk,
@@ -86,6 +87,7 @@ stdenv.mkDerivation rec {
     unzip
     yq
     installShellFiles
+    strace
   ]
   ++ lib.optionals (lib.versionAtLeast version "9") [
     nodejs
@@ -373,7 +375,7 @@ stdenv.mkDerivation rec {
       dotnet nuget add source "${bootstrapSdk.artifacts}"
     ''
     + ''
-      ${prepScript} $prepFlags
+      strace -f ${prepScript} $prepFlags
 
       runHook postConfigure
     '';

```

That's assuming it still crashes.
