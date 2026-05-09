From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dstask: add shell completion support
Date: Sat, 09 May 2026 16:29:38 +0000
Message-ID: <498792.rc3213429676@nixpkgs.nixlore.dev>
In-Reply-To: <498792.rc3213418487@nixpkgs.nixlore.dev>
References: <498792@nixpkgs.nixlore.dev> <498792.rc3213418487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498792#discussion_r3213429676
X-GitHub-Login: figsoda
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

`dstask _completions` which is used by all the completion scripts fails if `~/.dstask` doesn't exist, in the fish completion script this is only run once per shell session, so if the first `dstask _completions` call fails it will fail to complete for the whole session

this is an upstream bug that only happens once and shouldn't block the pr, i just happened to run into it every time because `nixpkgs-review --sandbox` mounts a fresh home directory every time
