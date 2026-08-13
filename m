From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {hister,nixos/hister,nixosTests.hister}: init at 0.17.0
Date: Thu, 13 Aug 2026 07:13:23 +0000
Message-ID: <512162.rc3773203048@nixpkgs.nixlore.dev>
In-Reply-To: <512162.patch.dcb6fc8d1213@nixpkgs.nixlore.dev>
References: <512162@nixpkgs.nixlore.dev> <512162.patch.dcb6fc8d1213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512162#discussion_r3773203048
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hister.nix b/nixos/modules/services/web-apps/hister.nix
> @@ -0,0 +1,220 @@
> [...]
> +      user = cfg.user;
> +      group = cfg.group;
> +      mode = "0750";
> +    };
> +
> +    systemd.services.hister = {
> +      description = "Hister web history service";
> +      after = [ "network.target" ];

May want to depend on `systemd-tmpfiles-{re,}setup.service` as well
