From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bentopdf: init at 1.11.2, nixos/bentopdf: init, nixosTests.bentopdf: init
Date: Tue, 27 Jan 2026 10:21:20 +0000
Message-ID: <484169.rc2731284549@nixpkgs.nixlore.dev>
In-Reply-To: <484169.patch.ec60ef02e12d@nixpkgs.nixlore.dev>
References: <484169@nixpkgs.nixlore.dev> <484169.patch.ec60ef02e12d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484169#discussion_r2731284549
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/bentopdf.nix b/nixos/modules/services/web-apps/bentopdf.nix
> @@ -0,0 +1,88 @@
> [...]
> +in
> +{
> +  options.services.bentopdf = {
> +    enable = lib.mkEnableOption "bentopdf Privacy First PDF Toolkit";
> +
> +    package = lib.mkPackageOption pkgs "bentopdf" {
> +      extraDescription = ''
> +        To use the "normal mode" variant of bentopdf, which includes all socials, marketing and explanatory texts, set this option to `pkgs.bentopdf.overrideAttrs { env.SIMPLE_MODE = false; }`.

```suggestion
        To use the "normal mode" variant of bentopdf, which includes all socials, marketing and explanatory texts, set this option to `pkgs.bentopdf.override { simpleMode = false; }`.
```

Use the `simpleMode` attr instead.
Also, I wonder if it's worth having a dedicated option for this, but probably not since most people will want to use the simple mode.
