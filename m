From: "ap-1" <ap-1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] garage: enable on darwin, move to by-name
Date: Mon, 16 Nov 2026 04:09:04 +0000
Message-ID: <585360.rc4581885809@nixpkgs.nixlore.dev>
In-Reply-To: <585360.rc4570428305@nixpkgs.nixlore.dev>
References: <585360@nixpkgs.nixlore.dev> <585360.rc4570428305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585360#discussion_r4581885809
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ga/garage_2/package.nix b/pkgs/by-name/ga/garage_2/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +        installShellCompletion --cmd garage \
> +          --bash <($out/bin/garage completions bash) \
> +          --fish <($out/bin/garage completions fish) \
> +          --zsh <($out/bin/garage completions zsh)
> +      '';
> +
> +  passthru = {
> +    tests = lib.optionalAttrs (!eol) nixosTests."garage_${lib.versions.major version}";

They did work on darwin locally, we're just waiting on https://github.com/NixOS/nixpkgs/pull/585379 to reach master
