From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windscribe: init at 2.24.13
Date: Mon, 07 Sep 2026 04:14:49 +0000
Message-ID: <560735.rc3946495209@nixpkgs.nixlore.dev>
In-Reply-To: <560735.patch.0d1eda764b28@nixpkgs.nixlore.dev>
References: <560735@nixpkgs.nixlore.dev> <560735.patch.0d1eda764b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560735#discussion_r3946495209
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/windscribe.nix b/nixos/modules/services/networking/windscribe.nix
> @@ -0,0 +1,94 @@
> [...]
> +      "d /var/lib/windscribe 0775 root windscribe -"
> +      "d /etc/windscribe 0755 root root -"
> +      "L+ /opt/windscribe - - - - ${cfg.package}/opt/windscribe"
> +      "C+ /etc/windscribe/platform - - - - ${pkgs.writeText "platform" "${platformTag}\n"}"
> +      "L+ /etc/windscribe/autostart - - - - ${cfg.package}/etc/windscribe/autostart"
> +      "d /var/run/amneziawg 0770 root windscribe -"
> +      "d /etc/systemd/resolved.conf.d 0755 root root -"
> +      "d /etc/iproute2 0755 root root -"

I don't think windscribe should be responsible for neither of these. Is it because it needs read access? If so, could you tack on any relevant groups in `SupplementaryGroups` and assert that the services are enabled?
