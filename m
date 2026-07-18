From: "alvr" <alvr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grimmory: init at 3.3.0, nixos/grimmory: init module, nixos/tests/grimmory: init tests
Date: Sat, 18 Jul 2026 10:32:54 +0000
Message-ID: <540077.rc3608179465@nixpkgs.nixlore.dev>
In-Reply-To: <540077.rc3573889110@nixpkgs.nixlore.dev>
References: <540077@nixpkgs.nixlore.dev> <540077.rc3573889110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540077#discussion_r3608179465
X-GitHub-Login: alvr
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

I can remove it without any problem. I added it because I based it on several modules that use the same behavior.
