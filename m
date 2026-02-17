From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] dotnet: february 2026 releases
Date: Tue, 17 Feb 2026 04:09:48 +0000
Message-ID: <489952.rc2814885609@nixpkgs.nixlore.dev>
In-Reply-To: <489952.patch.cfae040bb0ba@nixpkgs.nixlore.dev>
References: <489952@nixpkgs.nixlore.dev> <489952.patch.cfae040bb0ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489952#discussion_r2814885609
X-GitHub-Login: JamieMagee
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

The `||` block only checks `$? == 22`. Other curl failures would fall through silently to the fallback URL.
