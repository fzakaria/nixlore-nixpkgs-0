From: "Swarsel" <Swarsel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/homebox: update module
Date: Mon, 25 Aug 2025 21:55:37 +0000
Message-ID: <436651.rc2299227752@nixpkgs.nixlore.dev>
In-Reply-To: <436651.rc2299107463@nixpkgs.nixlore.dev>
References: <436651@nixpkgs.nixlore.dev> <436651.rc2299107463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436651#discussion_r2299227752
X-GitHub-Login: Swarsel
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

I don't believe the `HBOX_STORAGE_DATA` has any effect anymore. My (flawed) thinking was that this would let people continue to operate if they had their storage at the default location, but of course it would also break if a user had taken the steps to change it previously. You are right, I will change it to an assertion
