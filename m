From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Windsurf-Next as a package
Date: Thu, 23 Apr 2026 15:38:01 +0000
Message-ID: <512815.rc3131987911@nixpkgs.nixlore.dev>
In-Reply-To: <512815.patch.cc116adc1c35@nixpkgs.nixlore.dev>
References: <512815@nixpkgs.nixlore.dev> <512815.patch.cc116adc1c35@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512815#discussion_r3131987911
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wi/windsurf-next/package.nix b/pkgs/by-name/wi/windsurf-next/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  installPhase = if stdenv.hostPlatform.isLinux then
> +    (builtins.replaceStrings
> +      [ ''icon_file="$out/lib/windsurf-next/resources/app/resources/linux/code.png"'' ]
> +      [ ''icon_file="$out/lib/windsurf-next/resources/app/resources/linux/code-next.png"'' ]
> +      oldAttrs.installPhase)
> +  else
> +    oldAttrs.installPhase;
> +})

The Linux `installPhase` override relies on `builtins.replaceStrings` against the full generated `installPhase` string from `buildVscode`/`generic.nix`. This is quite brittle (any upstream change to that line/whitespace/path will make the replacement fail silently and reintroduce the original build failure). It also hardcodes the `windsurf-next` library path in the match/replacement, so future refactors of `libraryName` would require updating two places. Consider overriding the icon-copying logic more directly (e.g., by replacing the icon line with a small shell conditional that selects `code-next.png` if present, otherwise `code.png`), and avoid hardcoding the library path so the override stays resilient.
```suggestion
}).overrideAttrs (oldAttrs:
  let
    libraryPath = "$out/lib/${oldAttrs.libraryName}";
  in
  {
    installPhase = if stdenv.hostPlatform.isLinux then
      (builtins.replaceStrings
        [ ''icon_file="${libraryPath}/resources/app/resources/linux/code.png"'' ]
        [
          ''
            icon_dir="${libraryPath}/resources/app/resources/linux"
            if [ -f "$icon_dir/code-next.png" ]; then
              icon_file="$icon_dir/code-next.png"
            else
              icon_file="$icon_dir/code.png"
            fi
          ''
        ]
        oldAttrs.installPhase)
    else
      oldAttrs.installPhase;
  })
```
