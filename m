From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rnxcmp: init at 4.2.0
Date: Sun, 08 Feb 2026 03:30:45 +0000
Message-ID: <476718.rc2778445920@nixpkgs.nixlore.dev>
In-Reply-To: <476718.patch.a87c4b30fb15@nixpkgs.nixlore.dev>
References: <476718@nixpkgs.nixlore.dev> <476718.patch.a87c4b30fb15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476718#discussion_r2778445920
X-GitHub-Login: SuperSandro2000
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

We could use fetchzip above to do that already there
