From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beszel-agent: Enable systemd monitoring
Date: Fri, 20 Feb 2026 00:09:30 +0000
Message-ID: <461327.rc2830743087@nixpkgs.nixlore.dev>
In-Reply-To: <461327.rc2830737645@nixpkgs.nixlore.dev>
References: <461327@nixpkgs.nixlore.dev> <461327.rc2830737645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461327#discussion_r2830743087
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/beszel-agent.nix b/nixos/modules/services/monitoring/beszel-agent.nix
> @@ -75,14 +87,47 @@ in
>        KERNEL=="nvme[0-9]*", GROUP="disk", MODE="0660"
>      '';
>  
> +    # Add D-Bus policy for systemd service monitoring
> +    services.dbus.packages = lib.optionals (!cfg.environment.SKIP_SYSTEMD) [
> +      (pkgs.writeTextDir "share/dbus-1/system.d/beszel-agent.conf" ''

Maybe we just link https://beszel.dev/guide/systemd#services-not-appearing ?
