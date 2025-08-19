From: "tris203" <tris203@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.0.0-1.25319.11 -> 5.0.0-2.25371.17
Date: Tue, 19 Aug 2025 15:04:48 +0000
Message-ID: <434481.rc2285562329@nixpkgs.nixlore.dev>
In-Reply-To: <434481.rc2285487308@nixpkgs.nixlore.dev>
References: <434481@nixpkgs.nixlore.dev> <434481.rc2285487308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434481#discussion_r2285562329
X-GitHub-Login: tris203
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/roslyn-ls/runtimedownload.patch b/pkgs/by-name/ro/roslyn-ls/runtimedownload.patch
> @@ -0,0 +1,15 @@
> [...]
> ++++ b/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj
> +@@ -54,8 +54,8 @@
> +     <RuntimeIdentifiers Condition="'$(TargetRid)' == '' and '$(PortableTargetRid)' == ''">win-x64;win-arm64;linux-x64;linux-arm64;linux-musl-x64;linux-musl-arm64;osx-x64;osx-arm64</RuntimeIdentifiers>
> +
> +
> +-    <EnableRuntimePackDownload>false</EnableRuntimePackDownload>
> +-    <EnableAppHostPackDownload>false</EnableAppHostPackDownload>
> ++    <EnableRuntimePackDownload>true</EnableRuntimePackDownload>

```
/nix/store/k0z0ayma9s53pmplr9770zid9z9c0x9y-dotnet-sdk-10.0.100-preview.6.25358.103/share/dotnet/sdk/10.0.100-preview.6.25358.103/Microsoft.Common.CurrentVersion.targets(5382,5): error MSB3030: Could not copy the file "/build/source/artifacts/obj/Microsoft.CodeAnalysis.LanguageServer/Release/net9.0/linux-x64/apphost" because it was not found. [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]

Build FAILED.

/nix/store/k0z0ayma9s53pmplr9770zid9z9c0x9y-dotnet-sdk-10.0.100-preview.6.25358.103/share/dotnet/sdk/10.0.100-preview.6.25358.103/Microsoft.Common.CurrentVersion.targets(5382,5): error MSB3030: Could not copy the file "/build/source/artifacts/obj/Microsoft.CodeAnalysis.LanguageServer/Release/net9.0/linux-x64/apphost" because it was not found. [/build/source/src/LanguageServer/Microsoft.CodeAnalysis.LanguageServer/Microsoft.CodeAnalysis.LanguageServer.csproj]
    0 Warning(s)
    1 Error(s)

Time Elapsed 00:01:00.69
```
This was the error i was getting without this patch
