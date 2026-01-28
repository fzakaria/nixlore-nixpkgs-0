From: "charludo" <charludo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Wed, 28 Jan 2026 15:24:56 +0000
Message-ID: <484169.rc2737176461@nixpkgs.nixlore.dev>
In-Reply-To: <484169.rc2735039698@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.rc2735039698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2737176461
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,88 @@
> [...]
> +  options.services.bentopdf = {
> +    enable = lib.mkEnableOption "bentopdf Privacy First PDF Toolkit";
> +
> +    package = lib.mkPackageOption pkgs "bentopdf" {
> +      extraDescription = ''
> +        To use the "normal mode" variant of bentopdf, which includes all socials, marketing and explanatory texts, set this option to `pkgs.bentopdf.override { simpleMode = false; }`.
> +      '';
> +    };

I'm not sure I agree. Having your site listed/unlisted is up to the user as much as simple/normal mode is. Also it's not only yourself you are not showing the branding to (and yes, you yourself likely now what bento is if you are selfhosting it), but also all of your users.

Indeed, since this includes an FAQ and usage info, I'd even argue that this *should* be shown to users by default, and if they understand how bento works then they can go and disable those parts of the site.

But ultimately, I'd be happy to change my mind depending on what the upstream maintainers think.

@alam00000 we are discussing whether to enable `SIMPLE_MODE=true` for bentopdf by default in nixpkgs. Is this OK with you / do you have objections?
