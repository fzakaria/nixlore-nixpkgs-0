From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/68] various: replace `systemd.services.<name>.{script,preStart}` with `ExecStart{,Pre}`
Date: Sat, 18 Oct 2025 18:31:27 +0000
Message-ID: <448763.rc2442546889@nixpkgs.nixlore.dev>
In-Reply-To: <448763.patch.558d4428352f@nixpkgs.nixlore.dev>
References: <448763@nixpkgs.nixlore.dev> <448763.patch.558d4428352f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448763#discussion_r2442546889
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/tandoor-recipes.nix b/nixos/modules/services/misc/tandoor-recipes.nix
> @@ -119,6 +119,12 @@ in
>        after = lib.optional cfg.database.createLocally "postgresql.target";
>  
>        serviceConfig = {
> +        ExecStartPre = [
> +          "${lib.getExe' pkgs.coreutils "ln"} -sf ${manage} tandoor-recipes-manage"
> +
> +          # Let django migrate the DB as needed
> +          "${pkg}/bin/tandoor-recipes migrate"

`lib.getExe`?
