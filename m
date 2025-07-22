From: "icewind1991" <icewind1991@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/szurubooru: load secrets with systemd credentials + config permissions
Date: Tue, 22 Jul 2025 19:38:47 +0000
Message-ID: <427525.rc2223673171@nixpkgs.nixlore.dev>
In-Reply-To: <427525.rc2223451742@nixpkgs.nixlore.dev>
References: <427525@nixpkgs.nixlore.dev> <427525.rc2223451742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427525#discussion_r2223673171
X-GitHub-Login: icewind1991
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

Fixed
