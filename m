From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yq-go: generate and install man page
Date: Sat, 30 Aug 2025 02:05:00 +0000
Message-ID: <438458.rc2311736681@nixpkgs.nixlore.dev>
In-Reply-To: <438458.patch.41b164827ff5@nixpkgs.nixlore.dev>
References: <438458@nixpkgs.nixlore.dev> <438458.patch.41b164827ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438458#discussion_r2311736681
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yq/yq-go/package.nix b/pkgs/by-name/yq/yq-go/package.nix
> @@ -21,13 +22,21 @@ buildGoModule (finalAttrs: {
> [...]
>      installShellCompletion --cmd yq \
>        --bash <($out/bin/yq shell-completion bash) \
>        --fish <($out/bin/yq shell-completion fish) \
>        --zsh <($out/bin/yq shell-completion zsh)
> +
> +    patchShebangs ./scripts/generate-man-page*
> +    ./scripts/generate-man-page-md.sh
> +    ./scripts/generate-man-page.sh

How about we also mention the version in the manual page?

https://github.com/mikefarah/yq/blob/76c817009f99310f7719fc006e833b00036e8108/.github/workflows/release.yml#L35

```suggestion
    export MAN_HEADER="yq (https://github.com/mikefarah/yq/) version ${finalAttrs.version}"
    ./scripts/generate-man-page.sh
```
