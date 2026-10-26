From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nh: 4.4.2 -> 4.5.0
Date: Mon, 26 Oct 2026 14:51:34 +0000
Message-ID: <578415.rc4378681567@nixpkgs.nixlore.dev>
In-Reply-To: <578415.patch.b375382a1fa1@nixpkgs.nixlore.dev>
References: <578415@nixpkgs.nixlore.dev> <578415.patch.b375382a1fa1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578415#discussion_r4378681567
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
> @@ -1,46 +1,134 @@
> [...]
> +        # actually load *all* shell completions we generate with 'xtask dist'.
> +        # Elvish, for example isn't supported. So we have to be very explicit
> +        # about what we're installing, or this will fail.
> +        installShellCompletion --cmd ${finalAttrs.meta.mainProgram} ./comp/*.{bash,fish,zsh,nu}
> +        installManPage ./man/nh.1
> +      ''
> +    )
> +    + ''

Will need the condition check too.
