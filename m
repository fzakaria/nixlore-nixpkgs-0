From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: february 2026 releases
Date: Tue, 17 Feb 2026 12:43:57 +0000
Message-ID: <489952.rc2816856209@nixpkgs.nixlore.dev>
In-Reply-To: <489952.rc2814881177@nixpkgs.nixlore.dev>
References: <489952@nixpkgs.nixlore.dev> <489952.rc2814881177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489952#discussion_r2816856209
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -168,24 +170,31 @@ in
>  pkgs
>  // rec {
>    # use binary SDK here to avoid downgrading feature band
> -  sdk_8_0_1xx = combineSdk pkgs.dotnet_8.sdk pkgs.sdk_8_0_1xx-bin;
> +  # combining sdk_8 results in a broken ilcompiler
> +  sdk_8_0_1xx = if !pkgs.dotnet_8.vmr.meta.broken then pkgs.dotnet_8.sdk else pkgs.sdk_8_0_1xx-bin;

This is really unrelated to the upgrade, but when doing the upgrade I noticed that certain tests (e.g. `dotnetCorePackages.sdk_8_0_1xx.tests.console.cs.aot`) have been failing since cb2ca79bd0ef2c00d5c518c359d8e25bf34f9c28.  That change fixed building with ILCompiler, but the resulting executables don't run because the source-built SDK is missing the bits for setting RPATH.

`sdk_8_0_4xx` uses the binary SDK and source-built runtime, and I just confirmed that `dotnetCorePackages.sdk_8_0_{1,4}xx.tests` all pass on linux.  Are you seeing some other problem with 4xx?
