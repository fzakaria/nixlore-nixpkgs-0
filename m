From: "provokateurin" <provokateurin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: Add services.nextcloud.imaginary.enable option
Date: Mon, 10 Nov 2025 12:34:58 +0000
Message-ID: <460300.rc2510385359@nixpkgs.nixlore.dev>
In-Reply-To: <460300.rc2510363163@nixpkgs.nixlore.dev>
References: <460300@nixpkgs.nixlore.dev> <460300.rc2510363163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460300#discussion_r2510385359
X-GitHub-Login: provokateurin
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

Yes, see https://github.com/nextcloud/server/blob/503fda631648c978a9160bc2a31df194e9b20d98/lib/private/Preview/ImaginaryPDF.php.
When working on this I noticed that the docs are not up-to-date, so I based everything on https://github.com/nextcloud/server/blob/503fda631648c978a9160bc2a31df194e9b20d98/lib/private/PreviewManager.php#L277-L291 and will open an upstream PR soon.
