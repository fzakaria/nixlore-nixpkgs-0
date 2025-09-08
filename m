From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: introduce settingsToSections util, migrate existing rfc42 options to use settingsToSections, migrate oomd to rfc42
Date: Mon, 08 Sep 2025 08:44:17 +0000
Message-ID: <437477.rc2329561114@nixpkgs.nixlore.dev>
In-Reply-To: <437477.rc2328941958@nixpkgs.nixlore.dev>
References: <437477@nixpkgs.nixlore.dev> <437477.rc2328941958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437477#discussion_r2329561114
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/oomd.nix b/nixos/modules/system/boot/systemd/oomd.nix
> @@ -49,11 +53,7 @@ in
>      systemd.services.systemd-oomd.after = [ "systemd-sysusers.service" ];
>      systemd.services.systemd-oomd.wantedBy = [ "multi-user.target" ];
>  
> -    environment.etc."systemd/oomd.conf".text = lib.generators.toINI { } {
> -      OOM = cfg.extraConfig;
> -    };
> -
> -    systemd.oomd.extraConfig.DefaultMemoryPressureDurationSec = lib.mkDefault "20s"; # Fedora default

> Does this setting need to be migrated? Or was it intentionally dropped?

intentional, see 1dfd249772354e4d323ec2ac59c507279b68ea36
