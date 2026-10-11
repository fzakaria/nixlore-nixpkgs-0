From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Sun, 11 Oct 2026 19:51:16 +0000
Message-ID: <571548.rc4242978689@nixpkgs.nixlore.dev>
In-Reply-To: <571548.r5484637150@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev> <571548.r5484637150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#discussion_r4242978689
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone3000-bin/package.nix b/pkgs/by-name/to/tone3000-bin/package.nix
> @@ -0,0 +1,238 @@
> [...]
> +        xar --extract --file "$src" --directory pkg
> +        for component in _clap.pkg _vst3.pkg _standalone.pkg; do
> +          gzip --decompress --stdout "pkg/$component/Payload" \
> +            | (cd source && cpio --extract --make-directories --quiet)
> +        done
> +      '';
> +
> +  sourceRoot = "source";

```suggestion
mkdir pkg source
  xar -xf "$src" -C pkg
  for component in _clap.pkg _vst3.pkg _standalone.pkg; do
    gzip --decompress --stdout "pkg/$component/Payload" \
      | (cd source && cpio --extract --make-directories --quiet)
  done
```
