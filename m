From: "Diax170" <Diax170@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bezel: 1.0.0 -> 1.1.0, nixos/bezel: init
Date: Thu, 25 Jun 2026 08:35:22 +0000
Message-ID: <534821.rc3472986686@nixpkgs.nixlore.dev>
In-Reply-To: <534821.patch.b7c283c3ef09@nixpkgs.nixlore.dev>
References: <534821@nixpkgs.nixlore.dev> <534821.patch.b7c283c3ef09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534821#discussion_r3472986686
X-GitHub-Login: Diax170
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260625083522.YfNCGOa1vVIyL2px0uyLnX4THCZeuLXEUOKyAS7beko@z>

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

I'd also add an `extraPrograms` option and add those + bash to the unit's path, otherwise it might result in file not found errors. [My implementation here](https://github.com/Indra55/bezel/pull/7/changes#diff-4ad855f964337fecadb8cfa4374fbfe8a041edd28e60398a91b85c927fd8862fR56)
