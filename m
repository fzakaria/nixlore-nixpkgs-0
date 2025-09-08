From: "christoph-heiss" <christoph-heiss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] floorp: drop, replace with floorp-bin; init at 12.1.4
Date: Mon, 08 Sep 2025 12:44:56 +0000
Message-ID: <439994.rc2330134092@nixpkgs.nixlore.dev>
In-Reply-To: <439994.rc2325683434@nixpkgs.nixlore.dev>
References: <439994@nixpkgs.nixlore.dev> <439994.rc2325683434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439994#discussion_r2330134092
X-GitHub-Login: christoph-heiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix b/pkgs/by-name/fl/floorp-bin-unwrapped/package.nix
> @@ -0,0 +1,133 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +  ''
> +  + (
> +    if stdenv.hostPlatform.isDarwin then
> +      ''
> +        mkdir -p $out/Applications
> +        mv Firefox*.app "$out/Applications/Floorp.app"

Alright, just tested it, floorp-bin is broken in the same way as firefox-bin on macOS: https://github.com/NixOS/nixpkgs/pull/410404

floorp-bin-unwrapped works just fine. So either we break codesigning or advise people to use the unwrapped variant on macOS. 
@dtomvan Any preferences/suggestions?
