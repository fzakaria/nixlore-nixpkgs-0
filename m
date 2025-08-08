From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sing-box: 1.11.15 -> 1.12.3, nixos/sing-box: add user and group, nixosTests.sing-box: migrate config
Date: Fri, 08 Aug 2025 10:15:17 +0000
Message-ID: <430835.rc2262549026@nixpkgs.nixlore.dev>
In-Reply-To: <430835.rc2259449177@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev> <430835.rc2259449177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835#discussion_r2262549026
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/sing-box.nix b/nixos/modules/services/networking/sing-box.nix
> @@ -75,6 +83,13 @@ in
> [...]
> +    users = {
> +      users.sing-box = {
> +        isSystemUser = true;
> +        group = "sing-box";
> +      };
> +      groups.sing-box = { };
> +    };
> +  };

Sounds good.  Also note that from [systemd.exec](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#RuntimeDirectory=):

> If `DynamicUser=` is used, the logic for CacheDirectory=, LogsDirectory= and StateDirectory= is slightly altered: the directories are created below /var/cache/private, /var/log/private and /var/lib/private, respectively, which are host directories made inaccessible to unprivileged users, which ensures that access to these directories cannot be gained through dynamic user ID recycling. Symbolic links are created to hide this difference in behaviour. Both from perspective of the host and from inside the unit, the relevant directories hence always appear directly below /var/cache, /var/log and /var/lib.
