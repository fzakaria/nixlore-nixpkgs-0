From: "mio-aotearoa" <mio-aotearoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore-evolution: 3.7.0-unstable-2026-03-03 -> 3.7.0-unstable-2026-06-10
Date: Fri, 12 Jun 2026 00:27:50 +0000
Message-ID: <530469.rc3399934205@nixpkgs.nixlore.dev>
In-Reply-To: <530469.rc3392674266@nixpkgs.nixlore.dev>
References: <530469@nixpkgs.nixlore.dev> <530469.rc3392674266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530469#discussion_r3399934205
X-GitHub-Login: mio-aotearoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
> @@ -145,15 +137,20 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      # 2) Fix desktop entry to point to mscore-evo and avoid ID clash
>      desktop="$out/share/applications/mscore.desktop"
> -    substitute "$desktop" "$out/share/applications/mscore-evo.desktop" \
> -      --replace "Exec=mscore" "Exec=mscore-evo" \
> -      --replace "Name=MuseScore 3.7" "Name=MuseScore 3.7 (Evolution)" \
> -      --replace "Icon=mscore" "Icon=mscore-evo"
> -    rm $desktop
> +    sed -i \

if replace failed then the replace flag might be incorrect
