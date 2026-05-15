From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codex-acp: co-build codex in passthru tests
Date: Fri, 15 May 2026 17:47:18 +0000
Message-ID: <516784.rc3249943255@nixpkgs.nixlore.dev>
In-Reply-To: <516784.rc3238315779@nixpkgs.nixlore.dev>
References: <516784@nixpkgs.nixlore.dev> <516784.rc3238315779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516784#discussion_r3249943255
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codex-acp/package.nix b/pkgs/by-name/co/codex-acp/package.nix
> @@ -23,21 +24,23 @@ let
> [...]
>  
> -  # fetchCargoVendor only keeps the individual git crate subtrees, so restore
> -  # the workspace-root file that codex-core includes via ../../../../node-version.txt.
> +  # fetchCargoVendor only keeps the individual git crate subtrees. Older Codex
> +  # crates included this workspace-root file from codex-core.
>    postPatch = ''
> -    cp ${codexSrc}/codex-rs/node-version.txt "$cargoDepsCopy/source-git-0/node-version.txt"
> +    if [ -e ${codexSrc}/codex-rs/node-version.txt ]; then

Can you use suggestions when reviewing code? Ideally, you would include all the lines in your review selection

Do you mean?
```suggestion

```
