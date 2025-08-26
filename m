From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/homebox: update module
Date: Tue, 26 Aug 2025 14:58:04 +0000
Message-ID: <436651.rc2301282528@nixpkgs.nixlore.dev>
In-Reply-To: <436651.rc2299107463@nixpkgs.nixlore.dev>
References: <436651@nixpkgs.nixlore.dev> <436651.rc2299107463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436651#discussion_r2301282528
X-GitHub-Login: tebriel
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

I made a [generic comment in the release notes](https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes/rl-2511.section.md?plain=1#L106) when I bumped to 0.20, maybe you could add a little more context there about this assertion?
