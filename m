From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 1.7.7 -> 2.2.0
Date: Wed, 12 Nov 2025 06:27:44 +0000
Message-ID: <459211.rc2517051025@nixpkgs.nixlore.dev>
In-Reply-To: <459211.rc2515968806@nixpkgs.nixlore.dev>
References: <459211@nixpkgs.nixlore.dev> <459211.rc2515968806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459211#discussion_r2517051025
X-GitHub-Login: kachick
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

If our concern about using `subPackages` is only about testing, I think we can use them because this package disables the `checkPhase`.

https://github.com/NixOS/nixpkgs/blob/1af9d0d88739a3e0b0e64add12adce320ba1163f/pkgs/by-name/ne/nerdctl/package.nix#L41-L42

However, I agree that avoiding `subPackages` may make future updates more robust for this package. :+1: 
What about using `excludedPackages` instead, such as https://github.com/NixOS/nixpkgs/pull/459211/commits/f72632dcfb63e2e51958f5fe555d901de8386b68?
