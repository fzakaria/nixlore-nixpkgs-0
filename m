From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add services.nextcloud.imaginary.enable option
Date: Mon, 10 Nov 2025 12:29:42 +0000
Message-ID: <460300.rc2510363163@nixpkgs.nixlore.dev>
In-Reply-To: <460300.r3442982192@nixpkgs.nixlore.dev>
References: <460300@nixpkgs.nixlore.dev> <460300.r3442982192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460300#discussion_r2510363163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud-imaginary.nix b/nixos/modules/services/web-apps/nextcloud-imaginary.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +      nextcloud.settings = {
> +        preview_imaginary_url = "http://${config.services.imaginary.address}:${toString config.services.imaginary.port}";
> +
> +        # Imaginary replaces a few of the built-in providers, so the default value has to be adjusted.
> +        enabledPreviewProviders = lib.mkDefault [
> +          "OC\\Preview\\Imaginary"
> +          "OC\\Preview\\ImaginaryPDF"

You are sure about the PDF entry? it is not at https://docs.nextcloud.com/server/latest/admin_manual/installation/server_tuning.html#previews
