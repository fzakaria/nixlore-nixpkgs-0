From: "RatCornu" <RatCornu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/szurubooru: load secrets with systemd credentials + config permissions
Date: Tue, 22 Jul 2025 18:21:09 +0000
Message-ID: <427525.rc2223451742@nixpkgs.nixlore.dev>
In-Reply-To: <427525.patch.0b7b06b46b2e@nixpkgs.nixlore.dev>
References: <427525@nixpkgs.nixlore.dev> <427525.patch.0b7b06b46b2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427525#discussion_r2223451742
X-GitHub-Login: RatCornu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/szurubooru.nix b/nixos/modules/services/web-apps/szurubooru.nix
> @@ -299,19 +299,30 @@ in
> [...]
>          '';
> 
>          serviceConfig = {
> +          LoadCredential =
> +            [
> +              "secret:${cfg.server.settings.secretFile}"
> +              "database:${cfg.database.passwordFile}"
> +              "secret:${cfg.server.settings.secretFile}"

Isn't this line a duplicate of the one above?
