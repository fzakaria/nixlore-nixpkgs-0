From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mop: 1.0.0 -> 0-unstable-2025-12-20
Date: Sun, 28 Dec 2025 16:53:27 +0000
Message-ID: <472797.rc2649810828@nixpkgs.nixlore.dev>
In-Reply-To: <472797.rc2648788322@nixpkgs.nixlore.dev>
References: <472797@nixpkgs.nixlore.dev> <472797.rc2648788322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472797#discussion_r2649810828
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mop/package.nix b/pkgs/by-name/mo/mop/package.nix
> @@ -4,25 +4,21 @@
> [...]
> -    rev = "v${version}";
> -    sha256 = "sha256-oe8RG8E7xcp3ZqdDXYvpOVF3AfeSBFMherHD1YYFE/M=";
> +    rev = "64f37500a195d9c4e01eb3a97199b00515e9fd7a";
> +    hash = "sha256-j6+bzWfYTBMjgJbyd6JQno2eFTUGHYAv8c4x1Ocp878=";
>    };
>  
> -  vendorHash = "sha256-kLQH7mMmBSsS9av+KnnEuBwiH6hzBOSozrn+1X+8774=";
> +  vendorHash = "sha256-Jq6SMnCUvuccEP85x1EEYnafUEeBT+AmqeikFvesMYY=";

> It's currently not. I'm cleaning up the code and will push shortly

Awesome, I'm looking forward to it :)

> I don't think --rebuild will re-fetch the src attribute. Does nixpkgs-review (or nix) have a way to do this? The only way I found to do this was to get the src path, prune it (+other intermediate attributes), then build again.

Regular rebuild on the package like `nix build -f . mop --rebuild` won't refetch the source, but rebuilding the package's `src` attribute does refetch it: `nix build -f . mop.src --rebuild`.
I don't think it's possible with `nixpkgs-review`, I tried this but probably it's only rebuilding the `review-shell` derivation: `nixpkgs-review pr 472927 --package mop.src --build-args='--rebuild'`

> The bot right now does inference only based on commit name. It parses mop out of mop: $description. I'd like to add a more clever inference heuristic!

Yeah it would need some modification to work with treewides that has multiple packages in a single commit. What `nixpkgs-review` is doing, is checking the CI artifacts on the PR to determine what packages need rebuiding. Maybe there's an easier way to get it, but on a PR navigating to [Checks > Eval > compare > Upload the comparison artifact](https://github.com/NixOS/nixpkgs/actions/runs/20533029784/job/58987149908?pr=472797), the [artifact url](https://github.com/NixOS/nixpkgs/actions/runs/20533029784/artifacts/4973653695) points to a zip file with `changed-paths.json` that in this case contains `mop`.
