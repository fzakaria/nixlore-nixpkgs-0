From: "BronzeDeer" <BronzeDeer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcluster: add shell completion files
Date: Sun, 26 Jul 2026 09:52:26 +0000
Message-ID: <501416.rc3652222270@nixpkgs.nixlore.dev>
In-Reply-To: <501416.rc3574277522@nixpkgs.nixlore.dev>
References: <501416@nixpkgs.nixlore.dev> <501416.rc3574277522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501416#discussion_r3652222270
X-GitHub-Login: BronzeDeer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vc/vcluster/package.nix b/pkgs/by-name/vc/vcluster/package.nix
> @@ -41,9 +49,16 @@ buildGoModule (finalAttrs: {
> [...]
> +      --fish <($out/bin/vcluster completion fish) \
> +      --zsh <($out/bin/vcluster completion zsh)
> +  '';
> +
>    passthru.tests.version = testers.testVersion {
>      package = vcluster;
> -    command = "HOME=$(mktemp -d) vcluster --version";
> +    command = "vcluster --version";

the build ( which I think includes that test) has gone well without this revert on my local rebase and I'll push this to ci in a moment, AM I missing something here?
