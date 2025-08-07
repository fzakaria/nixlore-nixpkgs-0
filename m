From: "Moraxyc" <Moraxyc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] sing-box: 1.11.15 -> 1.12.3, nixos/sing-box: add user and group, nixosTests.sing-box: migrate config
Date: Thu, 07 Aug 2025 08:14:42 +0000
Message-ID: <430835.rc2259505520@nixpkgs.nixlore.dev>
In-Reply-To: <430835.rc2259449177@nixpkgs.nixlore.dev>
References: <430835@nixpkgs.nixlore.dev> <430835.rc2259449177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430835#discussion_r2259505520
X-GitHub-Login: Moraxyc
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

Actually, if we set `User=sing-box` in `serviceConfig`, it will retain the same name and there will be no conflict, which I think better follows the `sysuser rule`.

> User=, Group=
> When used in conjunction with DynamicUser= the user/group name specified is dynamically allocated at the time the service is started, and released at the time the service is stopped — unless it is already allocated statically (see below). If DynamicUser= is not used the specified user and group must have been created statically in the user database no later than the moment the service is started, for example using the [sysusers.d(5)](https://www.freedesktop.org/software/systemd/man/latest/sysusers.d.html#) facility, which is applied at boot or package install time. If the user does not exist by then program invocation will fail.
