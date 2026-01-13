From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dotnet: fix Y2026 FileVersion overflow (backport dotnet/dotnet#4043)
Date: Tue, 13 Jan 2026 17:22:53 +0000
Message-ID: <479689.rc2687379009@nixpkgs.nixlore.dev>
In-Reply-To: <479689.patch.2ad880e960cc@nixpkgs.nixlore.dev>
References: <479689@nixpkgs.nixlore.dev> <479689.patch.2ad880e960cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479689#discussion_r2687379009
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
> @@ -176,12 +176,30 @@ stdenv.mkDerivation rec {
>        src/source-build-reference-packages/src/referencePackages/Directory.Build.props
>  
>    ''
> +  + lib.optionalString (lib.versionAtLeast version "10") ''

Perhaps we could move this down below the 8/9 fixes, so they are all together and in order?
