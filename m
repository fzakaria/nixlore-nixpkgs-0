From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dragonfly-reverb: cleanup; add build options; disable vst2; add mrtnvgr to maintainers
Date: Thu, 29 Jan 2026 06:45:27 +0000
Message-ID: <471715.rc2740197953@nixpkgs.nixlore.dev>
In-Reply-To: <471715.patch.265f33d85d36@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev> <471715.patch.265f33d85d36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715#discussion_r2740197953
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/dr/dragonfly-reverb/package.nix b/pkgs/by-name/dr/dragonfly-reverb/package.nix
> @@ -33,27 +52,50 @@ stdenv.mkDerivation rec {
> [...]
> +    pushd bin
> +      for bin in DragonflyEarlyReflections DragonflyPlateReverb DragonflyHallReverb DragonflyRoomReverb; do
> +        ${lib.optionalString buildStandalone ''
> +          install -Dm755 $bin -t $out/bin
> +        ''}
> +
> +        ${lib.optionalString buildVST3 ''
> +          cp -r $bin.vst3 $out/lib/vst3

I don't understand where this dir get's created, but from testing, it seems like it does get created.
