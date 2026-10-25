From: "I-Al-Istannen" <I-Al-Istannen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] securo: init at 0.23.0, nixos/securo: init module, nixos/tests/securo: init tests
Date: Sun, 25 Oct 2026 19:22:38 +0000
Message-ID: <533641.rc4372088320@nixpkgs.nixlore.dev>
In-Reply-To: <533641.patch.a4dad20cd931@nixpkgs.nixlore.dev>
References: <533641@nixpkgs.nixlore.dev> <533641.patch.a4dad20cd931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533641#discussion_r4372088320
X-GitHub-Login: I-Al-Istannen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/securo.nix b/nixos/modules/services/web-apps/securo.nix
> @@ -0,0 +1,552 @@
> [...]
> +        type = types.str;
> +        default = "securo";
> +        description = "PostgreSQL database name.";
> +      };
> +
> +      user = mkOption {
> +        type = types.str;
> +        default = "securo";

What about
```
database.user.default = cfg.user;
database.name.default = cfg.database.user;
```

Apparently `ensureDBOwnership` in the nixos postgres module will also fail if the database name does not match the database role.

Having all the same name in the default config makes this a bit less likely maybe, not sure.
