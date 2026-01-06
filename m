From: "nim65s" <nim65s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] probe-rs-tools: add udev rules
Date: Tue, 06 Jan 2026 20:22:49 +0000
Message-ID: <476735.rc2666185094@nixpkgs.nixlore.dev>
In-Reply-To: <476735.rc2664931239@nixpkgs.nixlore.dev>
References: <476735@nixpkgs.nixlore.dev> <476735.rc2664931239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476735#discussion_r2666185094
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/probe-rs-tools/package.nix b/pkgs/by-name/pr/probe-rs-tools/package.nix
> @@ -35,6 +43,11 @@ rustPlatform.buildRustPackage rec {
>      openssl
>    ];
>  
> +  postInstall = ''
> +    install -D -m 444 ${udevRules} $out/etc/udev/rules.d/69-probe-rs.rules
> +    substituteInPlace $out/etc/udev/rules.d/69-probe-rs.rules --replace-fail plugdev dialout

Hum, do you mean the fact that I am replacing "plugdev" by "dialout" ?

I thought that it was just a different naming convention in NixOS, but maybe I'm just wrong here, and we can remove this line, and I should add my user to both "plugdev" and "dialout".

Looking around a bit more, it seems that maybe "plugdev" is more a Debian convention and "dialout" a RedHat convention. So probably we should just follow upstream.
