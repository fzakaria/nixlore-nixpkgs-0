From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_sdr-j-fm:_3.16-unstable-2023-12-07_=E2=86=92_3.?= =?utf-8?q?20-2025-10-07?=
Date: Sat, 04 Oct 2025 17:27:45 +0000
Message-ID: <448315.rc2404106344@nixpkgs.nixlore.dev>
In-Reply-To: <448315.rc2404077221@nixpkgs.nixlore.dev>
References: <448315@nixpkgs.nixlore.dev> <448315.rc2404077221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448315#discussion_r2404106344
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

> Sure, see https://github.com/JvanKatwijk/sdr-j-fm/blob/283d362241da94ea935da6476cc08bc4cf2e7564/devices/rtlsdr-handler/rtlsdr-handler.cpp#L113, without it nothing works.

This link explains only `librtlsdr.so`, not all of the rest of the `runtimeDependencies`. I think that this is also something that should be avoided. Usually open source packages don't need such `LD_LIBRARY_PATH` wrapping. In the worst case, we can use `substituteInPlace` and put there the full Nix path of `librtlsdr.so`.
