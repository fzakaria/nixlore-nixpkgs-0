From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] marksman: 2024-12-18 -> 2025-11-30
Date: Tue, 09 Dec 2025 09:08:34 +0000
Message-ID: <465158.rc2601722374@nixpkgs.nixlore.dev>
In-Reply-To: <465158.patch.d0028abcb760@nixpkgs.nixlore.dev>
References: <465158@nixpkgs.nixlore.dev> <465158.patch.d0028abcb760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465158#discussion_r2601722374
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/marksman/package.nix b/pkgs/by-name/ma/marksman/package.nix
> @@ -28,21 +31,19 @@ buildDotnetModule rec {
> [...]
> +  dotnet-runtime = dotnetCorePackages.runtime_9_0;
>  
>    postInstall = ''
>      install -m 644 -D -t "$out/share/doc/${pname}" LICENSE
>    '';
>  
>    passthru = {
>      updateScript = ./update.sh;

`nix-update` supports fetching nuget deps since a few months, previously the lack of this was the reason a shell script was added, please remove that too.
```suggestion
    updateScript = nix-update-script { };
```
