From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] windscribe: init at 2.24.13
Date: Mon, 07 Sep 2026 04:16:40 +0000
Message-ID: <560735.rc3946501699@nixpkgs.nixlore.dev>
In-Reply-To: <560735.patch.0d1eda764b28@nixpkgs.nixlore.dev>
References: <560735@nixpkgs.nixlore.dev> <560735.patch.0d1eda764b28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560735#discussion_r3946501699
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/windscribe.nix b/nixos/modules/services/networking/windscribe.nix
> @@ -0,0 +1,94 @@
> [...]
> +    systemd.tmpfiles.rules = [
> +      "d /var/run/windscribe 0775 root windscribe -"
> +      "d /var/log/windscribe 0775 root windscribe -"
> +      "d /var/lib/windscribe 0775 root windscribe -"
> +      "d /etc/windscribe 0755 root root -"
> +      "L+ /opt/windscribe - - - - ${cfg.package}/opt/windscribe"
> +      "C+ /etc/windscribe/platform - - - - ${pkgs.writeText "platform" "${platformTag}\n"}"
> +      "L+ /etc/windscribe/autostart - - - - ${cfg.package}/etc/windscribe/autostart"

Maybe create these symlinks at activation time instead

```
environment.etc = {
  "windscribe/platform".text = "${platformTag}\n";
  "windscribe/autostart".source = "${cfg.package}/etc/windscribe/autostart";
};
```
