From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gs1200-exporter: init at 2.11.12
Date: Thu, 21 May 2026 07:06:46 +0000
Message-ID: <505127.rc3279284485@nixpkgs.nixlore.dev>
In-Reply-To: <505127.patch.cf53c7c9175d@nixpkgs.nixlore.dev>
References: <505127@nixpkgs.nixlore.dev> <505127.patch.cf53c7c9175d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505127#discussion_r3279284485
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/gs1200-exporter.nix b/nixos/modules/services/monitoring/gs1200-exporter.nix
> @@ -0,0 +1,141 @@
> [...]
> +
> +    users.users.${cfg.user} = {
> +      isSystemUser = true;
> +      group = cfg.group;
> +      description = "gs1200-exporter service user";
> +    };
> +
> +    users.groups.${cfg.group} = { };

We *should* be able to use [DynamicUser](https://www.freedesktop.org/software/systemd/man/latest/systemd.exec.html#DynamicUser=) here instead of defining a user
