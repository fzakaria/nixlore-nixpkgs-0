From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwig-studio6: init at 6.0
Date: Sat, 28 Mar 2026 22:30:16 +0000
Message-ID: <503451.rc3005408434@nixpkgs.nixlore.dev>
In-Reply-To: <503451.r4026100490@nixpkgs.nixlore.dev>
References: <503451@nixpkgs.nixlore.dev> <503451.r4026100490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503451#discussion_r3005408434
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix b/pkgs/by-name/bi/bitwig-studio6-unwrapped/package.nix
> @@ -0,0 +1,148 @@
> [...]
> +      -not -path '*/resources/*' | \
> +    while IFS= read -r f ; do
> +      patchelf --set-interpreter "${stdenv.cc.bintools.dynamicLinker}" $f
> +      # make xdg-open overrideable at runtime
> +      wrapProgram $f \
> +        "''${gappsWrapperArgs[@]}" \
> +        --prefix PATH : "${lib.makeBinPath [ ffmpeg ]}" \
> +        --suffix PATH : "${lib.makeBinPath [ xdg-utils ]}" \

```suggestion
      wrapProgram $f \
        "''${gappsWrapperArgs[@]}" \
        --prefix PATH : "${
          lib.makeBinPath [
            ffmpeg
            xdg-utils
          ]
        }" \
```

I think this can be simplified.
