From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grimmory: init at 3.3.0, nixos/grimmory: init module, nixos/tests/grimmory: init tests
Date: Sat, 08 Aug 2026 12:45:27 +0000
Message-ID: <540077.rc3740690048@nixpkgs.nixlore.dev>
In-Reply-To: <540077.rc3573889110@nixpkgs.nixlore.dev>
References: <540077@nixpkgs.nixlore.dev> <540077.rc3573889110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540077#discussion_r3740690048
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/grimmory.nix b/nixos/modules/services/web-apps/grimmory.nix
> @@ -0,0 +1,289 @@
> [...]
> +
> +    users.groups.${cfg.group} = { };
> +
> +    systemd.tmpfiles.rules = [
> +      "d ${cfg.dataDir} 0700 ${cfg.user} ${cfg.group} -"
> +      "d ${cfg.booksDir} 0700 ${cfg.user} ${cfg.group} -"
> +      "d ${cfg.bookdropDir} 0700 ${cfg.user} ${cfg.group} -"
> +    ];

The removal of the tmpfiles code seems to have broken the integration test as the grimmory systemd service won't start unless `/var/lib/grimmory/{bookdrop,books}` exists due to its inclusion in `ReadWritePaths`.

I think perhaps a good compromise here would be to have the `booksDir` and `bookdropDir` default to being unset, which defaults the `APP_BOOKDROP_FOLDER` to a file path within the `dataDir`/`stateDirectory` (which ensures read/write access by the grimmory service.

In the case where a user sets these options, we can leave it to the user to ensure the paths exist, which allows the test and simple use case to persist while also allowing for user configuration.
