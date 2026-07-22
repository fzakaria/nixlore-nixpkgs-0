From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] k9s: wrap with kubectl in PATH
Date: Wed, 22 Jul 2026 17:33:04 +0000
Message-ID: <543780.rc3632400695@nixpkgs.nixlore.dev>
In-Reply-To: <543780.patch.ed261f75ee1c@nixpkgs.nixlore.dev>
References: <543780@nixpkgs.nixlore.dev> <543780.patch.ed261f75ee1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543780#discussion_r3632400695
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/k9/k9s/package.nix b/pkgs/by-name/k9/k9s/package.nix
> @@ -4,9 +4,11 @@
>    buildGoModule,
>    fetchFromGitHub,
>    installShellFiles,
> +  makeWrapper,
>    testers,
>    nix-update-script,
>    k9s,
> +  kubectl,

what do you think about an `withKubectl ? true` gate for this?  For example to allow users that pin a kubectl to a fixed version?  Might be handled by `--suffix`, but for example `bilibili-tui` does this for `withMpv`

https://github.com/NixOS/nixpkgs/blob/d4334910758429a4752d1bf638835a207844ed7e/pkgs/by-name/bi/bilibili-tui/package.nix#L14

This one is purely optional, take it or leave it 😄
