From: "Uzlkav" <Uzlkav@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ladybird: add ability to use alternative gui toolkits
Date: Sun, 31 May 2026 23:05:51 +0000
Message-ID: <526194.rc3331073216@nixpkgs.nixlore.dev>
In-Reply-To: <526194.rc3330374522@nixpkgs.nixlore.dev>
References: <526194@nixpkgs.nixlore.dev> <526194.rc3330374522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526194#discussion_r3331073216
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ladybird.nix b/nixos/modules/programs/ladybird.nix
> @@ -2,19 +2,52 @@
> [...]
>  in
>  {
> -  options = {
> -    programs.ladybird.enable = lib.mkEnableOption "the Ladybird web browser";
> -  };
> +  options.programs.ladybird = {
> +    enable = lib.mkEnableOption "the Ladybird web browser";
> +    package = lib.mkPackageOption pkgs "ladybird" { };

Renamed the commit to reflect just adding a package option, also switched `package` pulling from the `let..in` block to `cfg.package`, pulling from what the user has set, should be good now
