From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnxcmp: init at 4.2.0
Date: Sun, 08 Feb 2026 14:37:07 +0000
Message-ID: <476718.rc2779347040@nixpkgs.nixlore.dev>
In-Reply-To: <476718.rc2778445920@nixpkgs.nixlore.dev>
References: <476718@nixpkgs.nixlore.dev> <476718.rc2778445920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476718#discussion_r2779347040
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rn/rnxcmp/test.nix b/pkgs/by-name/rn/rnxcmp/test.nix
> @@ -0,0 +1,142 @@
> [...]
> +    runCommand "unzipped" { } ''
> +      mkdir "$out"
> +      cd '${files}'
> +      for filename in *; do
> +        gzip --verbose --decompress --keep --to-stdout "$filename" > "$out/$(basename "$filename" .gz)"
> +      done
> +      '${assert-dir-not-empty}' "$out"
> +    '';

I also need the zipped (not decompressed) files to test `CRZ2RNX`, so if I were to use `fetchzip`, I would still need to keep the calls to `fetchurl`. I would rather have an additional manual call to `gzip` than more downloads (and hashes). Or can you see a better way?
