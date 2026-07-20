From: "axodentally" <axodentally@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logrotate: Copy configFile to /etc, remove option
Date: Mon, 20 Jul 2026 15:13:31 +0000
Message-ID: <512581.rc3615360584@nixpkgs.nixlore.dev>
In-Reply-To: <512581.patch.7271b8c9577a@nixpkgs.nixlore.dev>
References: <512581@nixpkgs.nixlore.dev> <512581.patch.7271b8c9577a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512581#discussion_r3615360584
X-GitHub-Login: axodentally
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/logrotate.nix b/nixos/modules/services/logging/logrotate.nix
> @@ -255,27 +255,6 @@ in
> [...]
> -            "/var/log/*.log" {
> -              rotate 4
> -              weekly
> -            }
> -          ''';
> -        '';
> -      };
> -

If this option gets removed, `lib.mkRemovedOptionModule ["services" "logrotate" "configFile" ]` should be added with a descriptive/helpful migration message for the users, right?
