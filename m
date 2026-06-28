From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/journald: migrate to rfc42-style config
Date: Sun, 28 Jun 2026 07:04:54 +0000
Message-ID: <455499.rc3487496310@nixpkgs.nixlore.dev>
In-Reply-To: <455499.rc2893818201@nixpkgs.nixlore.dev>
References: <455499@nixpkgs.nixlore.dev> <455499.rc2893818201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455499#discussion_r3487496310
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/journald.nix b/nixos/modules/system/boot/systemd/journald.nix
> @@ -138,23 +115,8 @@ in
> [...]
> -          ForwardToSyslog=yes
> -        ''}
> -        Audit=${utils.systemdUtils.lib.toOption cfg.audit}
> -        ${cfg.extraConfig}
> -      '';
> -    };
> +    environment.etc."systemd/journald.conf".text =
> +      (utils.systemdUtils.lib.settingsToSections cfg.settings) + "\n${cfg.extraConfig}";

its still in the section, but with a visual separation intended to make it more obvious where what is coming from when reading the config file on disk later
