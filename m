From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onscripter: init at 20230825
Date: Thu, 16 Oct 2025 16:54:11 +0000
Message-ID: <451514.rc2436724868@nixpkgs.nixlore.dev>
In-Reply-To: <451514.rc2434433464@nixpkgs.nixlore.dev>
References: <451514@nixpkgs.nixlore.dev> <451514.rc2434433464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451514#discussion_r2436724868
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/on/onscripter/package.nix b/pkgs/by-name/on/onscripter/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +    ./fix-darwin-build.patch
> +  ];
> +
> +  nativeBuildInputs = [
> +    freetype
> +    SDL
> +    smpeg
> +  ];

I replaced it with the following:

```nix
  nativeBuildInputs = [
    # Take cross compilation into account
    (runCommand "onscripter-host-deps" {} ''
      mkdir -p $out/bin
      ln -s \
        ${lib.getDev freetype}/bin/freetype-config \
        ${lib.getDev SDL}/bin/sdl-config \
        ${lib.getDev smpeg}/bin/smpeg-config \
        $out/bin
    '')
  ];
```
