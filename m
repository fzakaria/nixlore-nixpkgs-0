From: "pancaek" <pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] various: use installFonts hook
Date: Sat, 17 Oct 2026 06:47:17 +0000
Message-ID: <495715.rc4301781024@nixpkgs.nixlore.dev>
In-Reply-To: <495715.rc3269367235@nixpkgs.nixlore.dev>
References: <495715@nixpkgs.nixlore.dev> <495715.rc3269367235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495715#discussion_r4301781024
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kh/khmeros/package.nix b/pkgs/by-name/kh/khmeros/package.nix
> @@ -13,14 +14,7 @@ stdenvNoCC.mkDerivation rec {
> [...]
> -    runHook preInstall
> -
> -    mkdir -p $out/share/fonts
> -    cp *.ttf $out/share/fonts
> -
> -    runHook postInstall
> -  '';
> +  nativeBuildInputs = [ installFonts ];

oh maybe, its been long enough now that I'm not sure, I can re-review soon
