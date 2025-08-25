From: "PatrickDaG" <PatrickDaG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/homebox: update module
Date: Mon, 25 Aug 2025 20:49:27 +0000
Message-ID: <436651.rc2299107463@nixpkgs.nixlore.dev>
In-Reply-To: <436651.patch.91352f2f836d@nixpkgs.nixlore.dev>
References: <436651@nixpkgs.nixlore.dev> <436651.patch.91352f2f836d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436651#discussion_r2299107463
X-GitHub-Login: PatrickDaG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/homebox.nix b/nixos/modules/services/web-apps/homebox.nix
> @@ -47,14 +59,18 @@ in
>    };
>  
>    config = mkIf cfg.enable {
> -    users.users.homebox = {
> +    warnings = mkIf (cfg.settings ? HBOX_STORAGE_DATA) [

Does it still work with `HBOX_STORAGE_DATA` if not it should probably be an assertion?
