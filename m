From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/redmine: Apply more hardening settings
Date: Mon, 07 Sep 2026 07:35:27 +0000
Message-ID: <555256.rc3947504252@nixpkgs.nixlore.dev>
In-Reply-To: <555256.patch.f51c234a8664@nixpkgs.nixlore.dev>
References: <555256@nixpkgs.nixlore.dev> <555256.patch.f51c234a8664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555256#discussion_r3947504252
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/redmine.nix b/nixos/modules/services/misc/redmine.nix
> @@ -461,16 +461,31 @@ in
> [...]
> +          cfg.stateDir
> +          "/run/redmine/files:/run/redmine"
> +        ];
> +        BindReadOnlyPaths = [
> +          builtins.storeDir
> +          "${config.security.pki.caBundle}:/etc/ssl/certs/ca-certificates.crt"
> +          "/etc/resolv.conf"
> +        ];

You may get away with less boilerplate for chroot by using `systemd.services.<name>.confinement`
