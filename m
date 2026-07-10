From: "Pandapip1" <Pandapip1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cosmic: migrate from gnome-keyring to oo7
Date: Fri, 10 Jul 2026 03:33:48 +0000
Message-ID: <539810.rc3556206092@nixpkgs.nixlore.dev>
In-Reply-To: <539810.rc3548916656@nixpkgs.nixlore.dev>
References: <539810@nixpkgs.nixlore.dev> <539810.rc3548916656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539810#discussion_r3556206092
X-GitHub-Login: Pandapip1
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

Let's take oo7-server for example. It has its systemd user service definitions, which are generally linked, as well as its `/lib`, which is also generally linked. However, some modules do add `/libexec` to `environment.pathsToLink`. Is it just the user service that we need? If so, it would probably be better to define that explicitly with `systemd.user.services`. Do we need `/libexec` in `environment.pathsToLink`? I don't think we do, it's not enabled by default, but it would, for example, work regardless if KDE plasma was installed alongside COSMIC because it adds `/libexec` to `environment.pathsToLink`.

Does oo7-portal need `/share/xdg-desktop-portal` in `pathsToLink`? Well then, we need to set `xdg.portal.enable = lib.mkDefault true;` to make sure that happens explictly (see https://github.com/search?q=repo%3ANixOS%2Fnixpkgs%20xdg.portal&type=code for other DEs doing this).

If it's just the systemd units? Fine, let's document that and move on, although I will point out that I can't really see any reason for `oo7-pam` to be in this list. Sorry for being so ornery about this, but stuff being added to `environment.systemPackages` that's not being added for its `/bin` makes me want to make sure everything's being set up correctly.
