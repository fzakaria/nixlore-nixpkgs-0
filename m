From: "dmkhitaryan" <dmkhitaryan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] legcord: fix app wmclass
Date: Tue, 12 May 2026 10:32:16 +0000
Message-ID: <516171.rc3225650941@nixpkgs.nixlore.dev>
In-Reply-To: <516171.rc3215444403@nixpkgs.nixlore.dev>
References: <516171@nixpkgs.nixlore.dev> <516171.rc3215444403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516171#discussion_r3225650941
X-GitHub-Login: dmkhitaryan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/le/legcord/package.nix b/pkgs/by-name/le/legcord/package.nix
> @@ -55,6 +57,9 @@ stdenv.mkDerivation (finalAttrs: {
>    buildPhase = ''
>      runHook preBuild
>  
> +    jq '.desktopName = "Legcord"' package.json > package.json.tmp
> +    mv package.json.tmp package.json

From what I see, there should be no practical difference in this case, but I like the flow with `sponge` more. Thank you for the suggestion.
