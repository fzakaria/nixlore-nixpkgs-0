From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: february 2026 releases
Date: Tue, 17 Feb 2026 04:07:53 +0000
Message-ID: <489952.rc2814881177@nixpkgs.nixlore.dev>
In-Reply-To: <489952.patch.cfae040bb0ba@nixpkgs.nixlore.dev>
References: <489952@nixpkgs.nixlore.dev> <489952.patch.cfae040bb0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489952#discussion_r2814881177
X-GitHub-Login: JamieMagee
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

What broke with ILCompiler when combining? This also changes `sdk_8_0_4xx` since it builds on `sdk_8_0_1xx`.
