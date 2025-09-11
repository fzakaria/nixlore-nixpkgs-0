From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twitch-cli: add shell completions
Date: Thu, 11 Sep 2025 19:11:07 +0000
Message-ID: <440014.rc2342099636@nixpkgs.nixlore.dev>
In-Reply-To: <440014.patch.da3226176434@nixpkgs.nixlore.dev>
References: <440014@nixpkgs.nixlore.dev> <440014.patch.da3226176434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440014#discussion_r2342099636
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tw/twitch-cli/package.nix b/pkgs/by-name/tw/twitch-cli/package.nix
> @@ -33,6 +34,18 @@ buildGoModule rec {
>      export HOME=$(mktemp -d)
>    '';
>  
> +  nativeBuildInputs = [ installShellFiles ];
> +
> +  postInstall = ''

```suggestion
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
