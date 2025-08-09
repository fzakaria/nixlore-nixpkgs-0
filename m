From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ifstate: init at 2.0.0
Date: Sat, 09 Aug 2025 10:59:55 +0000
Message-ID: <431047.rc2264667754@nixpkgs.nixlore.dev>
In-Reply-To: <431047.patch.8d8c9633bf0a@nixpkgs.nixlore.dev>
References: <431047@nixpkgs.nixlore.dev> <431047.patch.8d8c9633bf0a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431047#discussion_r2264667754
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ifstate.nix b/nixos/modules/services/networking/ifstate.nix
> @@ -0,0 +1,318 @@
> [...]
> +              path = [
> +                config.boot.initrd.systemd.package.util-linux
> +              ];
> +
> +              serviceConfig = {
> +                Type = "oneshot";
> +                # otherwise systemd starts ifstate again, after the encryption password was entered by the user
> +                RemainAfterExit = true;

Should `RemainAfterExit` be added to all ifstate systemd units?
