From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Tue, 11 Nov 2025 22:08:31 +0000
Message-ID: <459211.rc2515968806@nixpkgs.nixlore.dev>
In-Reply-To: <459211.patch.37d19665d713@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev> <459211.patch.37d19665d713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2515968806
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/nerdctl/package.nix b/pkgs/by-name/ne/nerdctl/package.nix
> @@ -6,38 +6,45 @@
> [...]
>        "-s"
>        "-w"
> -      "-X ${t}.Version=v${version}"
> +      "-X ${t}.Version=v${finalAttrs.version}"
>        "-X ${t}.Revision=<unknown>"
>      ];
> 
> +  subPackages = [ "cmd/nerdctl" ];

Setting `subPackages` also limits what tests are run.

Is it possible to at least get an explanation here? But ideally we wouldn't set this
There is an exclude you can do if there's dev tooling we don't need to ship. Or if you search for `unset subPackages` you'll find other packages which re-enable all tests.
