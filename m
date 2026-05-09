From: "remi-dupre" <remi-dupre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dstask: add shell completion support
Date: Sat, 09 May 2026 16:23:32 +0000
Message-ID: <498792.rc3213422801@nixpkgs.nixlore.dev>
In-Reply-To: <498792.rc3213418487@nixpkgs.nixlore.dev>
References: <498792@nixpkgs.nixlore.dev> <498792.rc3213418487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498792#discussion_r3213422801
X-GitHub-Login: remi-dupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ds/dstask/package.nix b/pkgs/by-name/ds/dstask/package.nix
> @@ -24,6 +30,13 @@ buildGoModule (finalAttrs: {
> 
>    doCheck = false;
> 
> +  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
> +    installShellCompletion --cmd dstask \
> +      --bash <($out/bin/dstask bash-completion) \
> +      --fish <($out/bin/dstask fish-completion) \

What is your issue?

I have been daily driving this branch with fish for at least a month, so I can confidently say "on my machine, it works" :sweat_smile:
