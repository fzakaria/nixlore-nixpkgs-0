From: "Rutherther" <Rutherther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/guix: refactor substituters options
Date: Sun, 24 May 2026 15:01:17 +0000
Message-ID: <492722.rc3294843243@nixpkgs.nixlore.dev>
In-Reply-To: <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
References: <492722@nixpkgs.nixlore.dev> <492722.patch.6bb01e9a0cae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492722#discussion_r3294843243
X-GitHub-Login: Rutherther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/guix/default.nix b/nixos/modules/services/misc/guix/default.nix
> @@ -266,224 +265,235 @@ in
> [...]
> +      };
> +
> +      users.users.guix-publish = lib.mkIf (cfg.publish.user == "guix-publish") {
> +        description = "Guix publish user";
> +        group = config.users.groups.guix-publish.name;
> +        isSystemUser = true;
> +      };
> +      users.groups.guix-publish = { };

This seems to be added always, unlike the guix-publish user. Is that intentional?
