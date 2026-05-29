From: "Coca162" <Coca162@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] npins: 0.4.1 -> 0.5.0
Date: Fri, 29 May 2026 12:10:49 +0000
Message-ID: <525541.rc3324223883@nixpkgs.nixlore.dev>
In-Reply-To: <525541.rc3324168156@nixpkgs.nixlore.dev>
References: <525541@nixpkgs.nixlore.dev> <525541.rc3324168156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525541#discussion_r3324223883
X-GitHub-Login: Coca162
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/np/npins/package.nix b/pkgs/by-name/np/npins/package.nix
> @@ -19,23 +20,40 @@ let
> [...]
> 
>    postFixup = ''
> +    installShellCompletion --cmd npins \
> +      --bash <($out/bin/npins-completions bash) \
> +      --fish <(cat <($out/bin/npins-completions fish) $src/completions/pin-completions.fish) \
> +      --zsh <($out/bin/npins-completions zsh)
> +
> +    rm $out/bin/npins-completions

I'll try copying something like in [ripgrep's packaging](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/ri/ripgrep/package.nix) to spit run it with a emulator as well
