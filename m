From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_sdr-j-fm:_3.16-unstable-2023-12-07_=E2=86=92_3.?= =?utf-8?q?20-2025-10-07?=
Date: Sat, 04 Oct 2025 20:03:49 +0000
Message-ID: <448315.rc2404151804@nixpkgs.nixlore.dev>
In-Reply-To: <448315.rc2404077221@nixpkgs.nixlore.dev>
References: <448315@nixpkgs.nixlore.dev> <448315.rc2404077221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448315#discussion_r2404151804
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sd/sdr-j-fm/package.nix b/pkgs/by-name/sd/sdr-j-fm/package.nix
> @@ -50,19 +56,33 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +
>    postInstall = ''
>      # Weird default of upstream
>      mv $out/linux-bin $out/bin
> +    mv $out/bin/fmreceiver{-3.15,}
> +
> +    wrapProgram $out/bin/fmreceiver \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.runtimeDependencies}

> without it nothing works.

@sikmir what exactly doesn't work? I built and ran this binary with and without this wrapping and it didn't fail. I got many times this message:

```
ALSA lib pcm_dmix.c:1000:(snd_pcm_dmix_open) unable to open slave
```

And many more... But no substantial failure.
