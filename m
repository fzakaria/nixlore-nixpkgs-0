From: "dotboris" <dotboris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] grimmory: init at 3.3.0, nixos/grimmory: init module, nixos/tests/grimmory: init tests
Date: Mon, 13 Jul 2026 20:24:09 +0000
Message-ID: <540077.rc3573889110@nixpkgs.nixlore.dev>
In-Reply-To: <540077.patch.7f63c4adb539@nixpkgs.nixlore.dev>
References: <540077@nixpkgs.nixlore.dev> <540077.patch.7f63c4adb539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540077#discussion_r3573889110
X-GitHub-Login: dotboris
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

suggestion: you might want to only include default values here. What if a user wants to configure a custom bookdrop directory and change its permissions? With this setup I don't believe it's possible. I'm giving this example because that's what I would do. I would put the bookdrop dir somewhere in /srv/bookdrop and have that setup so that it's owned by copyparty for file uploading and management while still accessible to grimmory to read and clean up.
