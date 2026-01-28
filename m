From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Wed, 28 Jan 2026 15:18:03 +0000
Message-ID: <484169.rc2737135083@nixpkgs.nixlore.dev>
In-Reply-To: <484169.rc2735039698@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.rc2735039698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2737135083
X-GitHub-Login: diogotcorreia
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

I have to disagree with you: the "normal" mode is made to promote the project and get someone to use it. It is a landing page essentially.
If you are self-hosting BentoPDF, you likely have already been to the official website and know what it is about.

Additionally, if you are exposing this to the public, you then might be hurting the project in two ways if you are not using simple mode:
- you might be confusing search engines that think your website is the official one
- if you are running an older version of the app, you might be serving outdated/incorrect information (even more relevant with the [recent docker hub account "compromise"](https://github.com/alam00000/bentopdf/issues/399))

While you might argue that the upstream default is to have simple mode disabled, we sometimes [differ](https://github.com/NixOS/nixpkgs/blob/1cd347bf3355fce6c64ab37d3967b4a2cb4b878c/nixos/modules/services/search/meilisearch.nix#L182) from upstream defaults in nixpkgs.
