From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] readest: update to 0.12.20, switch Linux builds to CEF and fix URI handling
Date: Mon, 26 Oct 2026 08:34:59 +0000
Message-ID: <574874.rc4375283600@nixpkgs.nixlore.dev>
In-Reply-To: <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
References: <574874@nixpkgs.nixlore.dev> <574874.patch.9c5bb14217a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574874#discussion_r4375283600
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/readest/package.nix b/pkgs/by-name/re/readest/package.nix
> @@ -92,69 +69,154 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    # our symlink next to the resources, after autoPatchelf has set its RUNPATH.
> +    fixCefRunpath() {
> +      patchelf --set-rpath \
> +        '$ORIGIN:'"$(patchelf --print-rpath "$out/lib/readest/readest")" \
> +        "$out/lib/readest/readest"
> +    }
> +    postFixupHooks+=(fixCefRunpath)
> +  '';

See https://github.com/NixOS/nixpkgs/pull/574874/changes#r4375275808

```suggestion
  buildInputs = [
    gtk3
    librsvg
    openssl

    # CEF
    finalAttrs.passthru.cefPath
    libGL
    libpulseaudio
    # TODO:
    # Uncomment when CEF enables its Speech Dispatcher backend for local
    # Web Speech voices; a configured Speech Dispatcher service is also required.
    #speechd-minimal
  ];

  preFixup = ''
    gappsWrapperArgs+=(
      # Preserve cargo-tauri.hook's NVIDIA explicit-sync workaround because
      # dontTauriFixup = true disables the hook's entire fixup script.
      --set-default __NV_DISABLE_EXPLICIT_SYNC 1

      # The opener plugin uses xdg-open to launch the browser for OAuth.
      --prefix PATH : "${lib.makeBinPath [ xdg-utils ]}"
    )
  '';
```
