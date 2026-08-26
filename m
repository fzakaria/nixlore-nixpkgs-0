From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/act: init
Date: Wed, 26 Aug 2026 18:03:54 +0000
Message-ID: <549034.rc3865427331@nixpkgs.nixlore.dev>
In-Reply-To: <549034.rc3713452695@nixpkgs.nixlore.dev>
References: <549034@nixpkgs.nixlore.dev> <549034.rc3713452695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549034#discussion_r3865427331
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/act.nix b/nixos/modules/programs/act.nix
> @@ -0,0 +1,26 @@
> [...]
> +{
> +  options.programs.act = {
> +    enable = lib.mkEnableOption "act";
> +    package = lib.mkPackageOption pkgs "act" { };
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];

If you have both docker and podman installed, shouldn't this module be able to select between them?
