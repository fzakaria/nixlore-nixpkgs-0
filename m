From: "nemeott" <nemeott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore-evolution: 3.7.0-unstable-2026-03-03 -> 3.7.0-unstable-2026-06-10
Date: Fri, 12 Jun 2026 07:40:47 +0000
Message-ID: <530469.rc3401570927@nixpkgs.nixlore.dev>
In-Reply-To: <530469.rc3392674266@nixpkgs.nixlore.dev>
References: <530469@nixpkgs.nixlore.dev> <530469.rc3392674266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530469#discussion_r3401570927
X-GitHub-Login: nemeott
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

Checking the previous logs. Here is the one before the changes and using `--replace`.

```log
substituteStream() in derivation musescore-evolution-3.7.0-unstable-2026-03-11: 
    WARNING: '--replace' is deprecated, use --replace-{fail,warn,quiet}.
    (file '/nix/store/bvy66g5swr2rqkjfampkmf13403qk3bj-musescore-evolution-3.7.0-unstable-2026-03-11/share/applications/mscore.desktop')
/nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux/setup:
    line 270: --replace: command not found
error: builder for '/nix/store/sxhi1an03npvhvaz3gkrfl1j2yhx5bj4-musescore-evolution-3.7.0-unstable-2026-03-11.drv'
    failed with exit code 127;
```

Then I tried using replace fail and got this:

```log
/nix/store/jci7gw90lh2vdjaxkb6pzf9xp4v08wzs-stdenv-linux/setup:
    line 270: --replace-fail: command not found
```

Is this not how you are supposed to use replace fail?

I think I had something like this:

```bash
substitute "$desktop" "$out/share/applications/mscore-evo.desktop" \
  --replace-fail "Exec=mscore" "Exec=mscore-evo" \
  ...
```
