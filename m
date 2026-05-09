From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dstask: add shell completion support
Date: Sat, 09 May 2026 16:19:50 +0000
Message-ID: <498792.rc3213418487@nixpkgs.nixlore.dev>
In-Reply-To: <498792.patch.0f2be1f70b1f@nixpkgs.nixlore.dev>
References: <498792@nixpkgs.nixlore.dev> <498792.patch.0f2be1f70b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498792#discussion_r3213418487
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

the fish completion seems to be broken

```suggestion
```
