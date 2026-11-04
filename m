From: "BatteredBunny" <BatteredBunny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] session-desktop: 1.18.1 -> 1.18.3; clean up
Date: Wed, 04 Nov 2026 13:29:14 +0000
Message-ID: <582753.rc4468098856@nixpkgs.nixlore.dev>
In-Reply-To: <582753.rc4465435651@nixpkgs.nixlore.dev>
References: <582753@nixpkgs.nixlore.dev> <582753.rc4465435651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582753#discussion_r4468098856
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/se/session-desktop/package.nix b/pkgs/by-name/se/session-desktop/package.nix
> @@ -24,50 +22,39 @@
> [...]
> +      hash = "sha256-jM070usyclJp59E/AIRu7IYGjIEFPJXCcL9SeYPwLgI=";
>      };
>  
> -    postPatch = ''
> -      sed -i -E 's/--runtime-version=[^[:space:]]*/--runtime-version=${electron.version}/' package.json
> -    '';
> +    patches = [
> +      # Crashes while sending message on darwin otherwise

Hope its better now
