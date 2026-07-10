From: "salva09" <salva09@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Fri, 10 Jul 2026 06:19:32 +0000
Message-ID: <539810.rc3556785482@nixpkgs.nixlore.dev>
In-Reply-To: <539810.rc3548916656@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev> <539810.rc3548916656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#discussion_r3556785482
X-GitHub-Login: salva09
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/desktops/oo7.nix b/nixos/modules/services/desktops/oo7.nix
> @@ -0,0 +1,39 @@
> [...]
> +  options.services.oo7 = {
> +    enable = lib.mkEnableOption ''
> +      oo7, a service providing the Secret Service D-Bus API.
> +    '';
> +  };
> +
> +  config = lib.mkIf cfg.enable {
> +    environment.systemPackages = [

I think you are right, after testing again with all the new fixes, I could remove tha packages from `systemPackages` and the service still worked fine
