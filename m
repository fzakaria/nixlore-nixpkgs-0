From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_sdr-j-fm:_3.16-unstable-2023-12-07_=E2=86=92_3.?= =?utf-8?q?20-2025-10-07?=
Date: Sat, 04 Oct 2025 17:29:49 +0000
Message-ID: <448315.rc2404106978@nixpkgs.nixlore.dev>
In-Reply-To: <448315.rc2404077221@nixpkgs.nixlore.dev>
References: <448315@nixpkgs.nixlore.dev> <448315.rc2404077221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448315#discussion_r2404106978
X-GitHub-Login: sikmir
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

> This link explains only librtlsdr.so, not all of the rest of the runtimeDependencies.

The same for other devices: https://github.com/search?q=repo%3AJvanKatwijk%2Fsdr-j-fm%20dlopen&type=code
