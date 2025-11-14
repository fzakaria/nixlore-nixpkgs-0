From: "starius" <starius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart: add fetchGitHashesScript
Date: Fri, 14 Nov 2025 06:01:43 +0000
Message-ID: <461421.rc2525871256@nixpkgs.nixlore.dev>
In-Reply-To: <461421.patch.505f22a47b3a@nixpkgs.nixlore.dev>
References: <461421@nixpkgs.nixlore.dev> <461421.patch.505f22a47b3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461421#discussion_r2525871256
X-GitHub-Login: starius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/si/sideswap/package.nix b/pkgs/by-name/si/sideswap/package.nix
> @@ -90,10 +91,21 @@ flutter332.buildFlutterApplication rec {
> [...]
> +      (
> +        (_experimental-update-script-combinators.copyAttrOutputToFile "sideswap.pubspecSource" ./pubspec.lock.json)
> +        // {
> +          supportedFeatures = [ ];
> +        }
> +      )
>        {
> -        command = [ ./update-gitHashes.py ];

Great that the script was deduplicated! Thank you!
