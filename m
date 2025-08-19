From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] roslyn-ls: 5.0.0-1.25319.11 -> 5.0.0-2.25371.17
Date: Tue, 19 Aug 2025 15:05:34 +0000
Message-ID: <434481.rc2285564612@nixpkgs.nixlore.dev>
In-Reply-To: <434481.rc2285487308@nixpkgs.nixlore.dev>
References: <434481@nixpkgs.nixlore.dev> <434481.rc2285487308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434481#discussion_r2285564612
X-GitHub-Login: corngood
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

Yeah, I'm also not sure how easy it'll be, so I'll try to take a look at some point too.  Maybe we can solve it globally.

The problem is that each SDK has hardcoded versions of the lower versioned runtimes it supports, so updating the 10 sdk might make it look for 8.0.18 instead of 8.0.17, when only one of them will be available in nixpkgs.

Usually we avoid this by updating all versions in parallel, but since 10 is prerelease, its releases haven't been simultaneous with 8/9.
