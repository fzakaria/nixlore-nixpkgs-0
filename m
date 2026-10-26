From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Mon, 26 Oct 2026 08:34:03 +0000
Message-ID: <574874.rc4375275808@nixpkgs.nixlore.dev>
In-Reply-To: <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4375275808
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -92,69 +69,154 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
> +    export CEF_PATH="$NIX_BUILD_TOP/cef"
> +    mkdir -p "$CEF_PATH"
> +
> +    # The Rust bindings expect the runtime libraries and resources in one directory.
> +    # https://github.com/chromiumembedded/cef/blob/be1e15d/tools/distrib/linux/README.minimal.txt
> +    ln -s ${cef-binary}/Release/* ${cef-binary}/Resources/* "$CEF_PATH/"
> +    ln -s ${cef-binary}/include "$CEF_PATH/include"

I've iterated a bit on this, and I think composing a custom cefPath (taken from [graphite](https://github.com/NixOS/nixpkgs/blob/3fbbacc06fdc4dce74685a7dd636027a605eec91/pkgs/by-name/gr/graphite/package.nix#L72-L84)) would be best:

```nix
  buildInputs = [
    gtk3
    librsvg
    openssl

    # CEF
    libGL
    libpulseaudio
    # TODO:
    # Uncomment when CEF enables its Speech Dispatcher backend for local
    # Web Speech voices; a configured Speech Dispatcher service is also required.
    #speechd-minimal
  ];

  env.CEF_PATH = finalAttrs.passthru.cefPath;

  passthru = {
    cefPath = cef-binary.overrideAttrs (finalAttrs: {
      pname = "cef-path";
      postInstall = ''
        find $out -mindepth 1 -delete
        strip ./Release/*.so*

        mkdir -p $out/lib
        mv ./Release/*.so* $out/lib/
        mv ./Release/* $out/

        find "./Resources/locales" -maxdepth 1 -type f ! -name 'en-US.pak' -delete
        mv ./Resources/* $out/
        mv ./include $out/

        cat ./CREDITS.html | ${xz}/bin/xz -9 -e -c > $out/CREDITS.html.xz
      '';
    });

    updateScript = nix-update-script { };
  };
```

This simplifies the build:

```nix
  preBuild = ''
    # Assert that `cef-dll-sys` and `cef-binary`'s major versions are the same
    cefMajor=$(
      grep -A1 '^name = "cef-dll-sys"$' "$cargoDepsLockfile" |
        sed -nE 's/^version = "([0-9]+)\..*/\1/p'
    )

    if [ "$cefMajor" != "${lib.versions.major cef-binary.version}" ]; then
      echo "readest: Cargo.lock wants CEF major '$cefMajor', but cef-binary is ${cef-binary.version}" >&2
      exit 1
    fi

    # Set up pdf.js assets.
    pnpm setup-vendors

    # Tauri embeds frontendDist during the Rust build.
    pnpm --filter @readest/readest-app build
  '';
```

Install:

```nix
  postInstall = ''
    # Pass OAuth callback URLs and opened files to the application.
    # Remove once cargo-tauri includes https://github.com/tauri-apps/tauri/pull/15929.
    substituteInPlace "$out/share/applications/readest.desktop" \
      --replace-fail $'Exec=readest\n' $'Exec=readest %U\n'
  '';
```

and fixup:

```nix
  preFixup = ''
    addAutoPatchelfSearchPath --no-recurse ${finalAttrs.passthru.cefPath}

    gappsWrapperArgs+=(
      # Preserve cargo-tauri.hook's NVIDIA explicit-sync workaround because
      # dontTauriFixup = true disables the hook's entire fixup script.
      --set-default __NV_DISABLE_EXPLICIT_SYNC 1

      # The opener plugin uses xdg-open to launch the browser for OAuth.
      --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"
    )
  '';
```
