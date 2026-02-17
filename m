From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: february 2026 releases
Date: Tue, 17 Feb 2026 12:54:35 +0000
Message-ID: <489952.rc2816898206@nixpkgs.nixlore.dev>
In-Reply-To: <489952.rc2814885609@nixpkgs.nixlore.dev>
References: <489952@nixpkgs.nixlore.dev> <489952.rc2814885609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489952#discussion_r2816898206
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/update.nix b/pkgs/development/compilers/dotnet/update.nix
> @@ -138,17 +138,24 @@ writeScript "update-dotnet-vmr.sh" ''
> [...]
>              if lib.versionAtLeast channel "10" then "dotnet/source-build" else "source-built-artifacts/assets"
> -          }/Private.SourceBuilt.Artifacts.$artifactsVersion.$defaultArtifactsRid.tar.gz
> +          }/$artifactsFile
> +
> +          curl -fsSL "$artifactsUrl" --head || {
> +            [[ $? == 22 ]]
> +            artifactsUrl=https://ci.dot.net/public/source-build/$artifactsFile
> +          }

If curl returns anything non-zero other than 22 it should hit the error handler (`set -e`) after executing `[[`.  I didn't test this exact path in the script, but I did test this logic in a local bash shell with curl.
