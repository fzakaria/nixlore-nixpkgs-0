From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/upki: symlink upki config file in etc
Date: Thu, 27 Aug 2026 15:32:20 +0000
Message-ID: <554750.rc3873256161@nixpkgs.nixlore.dev>
In-Reply-To: <554750.rc3872080899@nixpkgs.nixlore.dev>
References: <554750@nixpkgs.nixlore.dev> <554750.rc3872080899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554750#discussion_r3873256161
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/upki.nix b/nixos/modules/programs/upki.nix
> @@ -38,6 +38,8 @@ in
>    config = lib.mkIf cfg.enable {
>      environment.systemPackages = [ cfg.package ];
>  
> +    environment.etc."upki/config.toml".source = configFile;
> +
>      services.upki.settings = {
>        cache-dir = lib.mkDefault "/var/cache/upki";
>        revocation.fetch-url = lib.mkDefault "https://upki.rustls.dev/";

I also added `ConfigurationDirectory=upki` to make explicit that upki needs to read from `/etc`.
