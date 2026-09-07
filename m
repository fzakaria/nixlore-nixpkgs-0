From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/redmine: Apply more hardening settings
Date: Mon, 07 Sep 2026 08:05:25 +0000
Message-ID: <555256.rc3947705044@nixpkgs.nixlore.dev>
In-Reply-To: <555256.rc3947504252@nixpkgs.nixlore.dev>
References: <555256@nixpkgs.nixlore.dev> <555256.rc3947504252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555256#discussion_r3947705044
X-GitHub-Login: felixsinger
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

Thanks! Will look at this.
