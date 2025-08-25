From: "Ezjfc" <Ezjfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] animdustry: init at 1.2-unstable-2025-09-18
Date: Mon, 25 Aug 2025 23:11:06 +0000
Message-ID: <436806.rc2299331412@nixpkgs.nixlore.dev>
In-Reply-To: <436806.rc2298535865@nixpkgs.nixlore.dev>
References: <436806@nixpkgs.nixlore.dev> <436806.rc2298535865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436806#discussion_r2299331412
X-GitHub-Login: Ezjfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/animdustry/package.nix b/pkgs/by-name/an/animdustry/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +
> +    mv $out/bin/main $out/bin/animdustry
> +    wrapProgram $out/bin/animdustry \
> +      --suffix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          libpulseaudio
> +        ]
> +      }

Sorry, patchelf did not work well for it. I am getting errors like this:
```
nix-configurations/pkgs on  wip [✘»!+?] took 59s 
❯ ./result/bin/animdustry
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: no version information available (required by /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry)
/home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: symbol lookup error: /home/rickastley/Documents/nix/nix-configurations/pkgs/./result/bin/animdustry: undefined symbol: , version 
```

when I build it with
```bash
    BIN="$out/bin/animdustry"
    mv $out/bin/main $BIN
    patchelf --set-interpreter ${stdenv.cc.bintools.dynamicLinker} $BIN
    patchelf --set-rpath ${
      lib.makeLibraryPath (
        buildInputs ++ [ libpulseaudio ]
      )
    }:$(patchelf --print-rpath $BIN) $BIN
```

Using `autoPatchelfHook` also did not work as `libpulseaudio` required by `animdustry` could not be detected by `ldd`.
