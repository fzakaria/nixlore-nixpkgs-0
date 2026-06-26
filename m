From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Fri, 26 Jun 2026 02:35:43 +0000
Message-ID: <534821.rc3478819960@nixpkgs.nixlore.dev>
In-Reply-To: <534821.rc3472986686@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.rc3472986686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3478819960
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/bezel.nix b/nixos/modules/services/hardware/bezel.nix
> @@ -0,0 +1,35 @@
> [...]
> +{
> +  options.services.bezel = {
> +    enable = lib.mkEnableOption "Bezel trackpad gesture daemon";
> +    package = lib.mkPackageOption pkgs "bezel" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    systemd.user.services.bezel = {

~~I like the idea, but the user might configure to use other programs instead of the default.  Maybe adding an `extraConfig` option is better, since we don't want unnecessary programs to be installed.~~

Nevermind, I see what you are saying.
