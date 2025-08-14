From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnet: fix problems with --runtime flags
Date: Thu, 14 Aug 2025 23:54:58 +0000
Message-ID: <432571.rc2277964953@nixpkgs.nixlore.dev>
In-Reply-To: <432571.patch.4910a4d3948d@nixpkgs.nixlore.dev>
References: <432571@nixpkgs.nixlore.dev> <432571.patch.4910a4d3948d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432571#discussion_r2277964953
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh b/pkgs/build-support/dotnet/build-dotnet-module/hook/dotnet-hook.sh
> @@ -1,5 +1,9 @@
>  # shellcheck shell=bash
>  
> +_dotnetIsSolution() {
> +  dotnet sln ${1:+"$1"} list 2>/dev/null

@js6pak reminded me of .slnx, so I switched this to use `dotnet sln list` to avoid duplicating that internal logic.  There's also .slnf and various differences between versions.
