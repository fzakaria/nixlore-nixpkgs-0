From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cargo-bundle: unstable-2023-08-18 -> 0.9.0
Date: Fri, 28 Nov 2025 00:33:17 +0000
Message-ID: <465636.rc2570197934@nixpkgs.nixlore.dev>
In-Reply-To: <465636.rc2570130492@nixpkgs.nixlore.dev>
References: <465636@nixpkgs.nixlore.dev> <465636.rc2570130492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465636#discussion_r2570197934
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/cargo-bundle/package.nix b/pkgs/by-name/ca/cargo-bundle/package.nix
> @@ -6,39 +6,63 @@
> [...]
> -  buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
> +  buildInputs = [
> +    squashfsTools
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
>      libxkbcommon
>      wayland
> +    openssl

`cargo-bundle` now uses reqwest: https://github.com/burtonageo/cargo-bundle/blob/01ae2539d0d49384bc3f7d2d151dbda297f45abf/src/bundle/linux/appimage_bundle.rs#L78-L81

Thus removing `openssl` leads to this:

```text
warning: Git tree '/home/progrm_jarvis/Projects/nixpkgs' is dirty
error: Cannot build '/nix/store/4hr970d9f3wv3im99dy43fp6bjxbl030-cargo-bundle-0.9.0.drv'.
       Reason: builder failed with exit code 101.
       Output paths:
         /nix/store/0y0k4r16ldlrhyxjawr8r6aschd1bcc4-cargo-bundle-0.9.0
       Last 25 log lines:
       >
       >
       >   cargo:warning=Could not find directory of OpenSSL installation, and this `-sys` crate cannot proceed without this knowledge. If OpenSSL is installed and this crate had trouble finding it,  you can set the `OPENSSL_DIR` environment variable for the compilation process. See stderr section below for further information.
       >
       >   --- stderr
       >
       >
       >   Could not find directory of OpenSSL installation, and this `-sys` crate cannot
       >   proceed without this knowledge. If OpenSSL is installed and this crate had
       >   trouble finding it,  you can set the `OPENSSL_DIR` environment variable for the
       >   compilation process.
       >
       >   Make sure you also have the development packages of openssl installed.
       >   For example, `libssl-dev` on Ubuntu or `openssl-devel` on Fedora.
       >
       >   If you're in a situation where you think the directory *should* be found
       >   automatically, please open a bug at https://github.com/sfackler/rust-openssl
       >   and include information about your system as well as this message.
       >
       >   $HOST = x86_64-unknown-linux-gnu
       >   $TARGET = x86_64-unknown-linux-gnu
       >   openssl-sys = 0.9.109
       >
       >
       > warning: build failed, waiting for other jobs to finish...
       For full logs, run:
         nix log /nix/store/4hr970d9f3wv3im99dy43fp6bjxbl030-cargo-bundle-0.9.0.drv
 ```
