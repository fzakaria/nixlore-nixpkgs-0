From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dotnet: mark dotnet 8/9 insecure
Date: Sat, 21 Nov 2026 18:15:11 +0000
Message-ID: <591395.rc4654250175@nixpkgs.nixlore.dev>
In-Reply-To: <591395.patch.4998b4885a80@nixpkgs.nixlore.dev>
References: <591395@nixpkgs.nixlore.dev> <591395.patch.4998b4885a80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591395#discussion_r4654250175
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/binary/build-dotnet.nix b/pkgs/development/compilers/dotnet/binary/build-dotnet.nix
> @@ -239,15 +239,27 @@ mkWrapper type (
> [...]
> +          "9"
> +        ])
> +        (
> +          let
> +            message = "Dotnet SDK ${version} is EOL, please use 10.0 (LTS) or 11.0 (Current)";
> +          in
> +          {
> +            problems.deprecated = {

`problems.deprecated` seems like the right tool here:

> - "deprecated": The package relies on software which has reached its end of life.

However, it doesn't break evaluation, and I can't find anywhere that uses it (outside of 'problems' tests), so for now I've left `knownVulnerabilities`.

Advice on this would be appreciated.
