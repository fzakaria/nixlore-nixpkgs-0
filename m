From: "pgattic" <pgattic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] horizon: init at 0.2.87 & 2026-12-07
Date: Fri, 30 Oct 2026 17:29:37 +0000
Message-ID: <580999.rc4426546663@nixpkgs.nixlore.dev>
In-Reply-To: <580999@nixpkgs.nixlore.dev>
References: <580999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580999#discussion_r4426546663
X-GitHub-Login: pgattic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261030172937.-7GCd2d3765-dpjfk2CcWhjoazkMMYxQgPJgkj8m5hc@z>

> diff --git a/pkgs/by-name/ho/horizon-launcher/package.nix b/pkgs/by-name/ho/horizon-launcher/package.nix
> @@ -0,0 +1,93 @@
> [...]
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -Dm755 target/${stdenv.hostPlatform.rust.cargoShortTarget}/release/horizon-launcher $out/bin/horizon-launcher
> +
> +    wrapProgram $out/bin/horizon-launcher \
> +      --prefix PATH : ${lib.makeBinPath [ jdk25 ]}

Seeing the following runtime error on startup:

```
thread 'main' (33661) panicked at /build/horizon-launcher-0.2.28-vendor/source-registry-0/gpui-0.2.2/src/platform/linux/wayland/client.rs:449:49:
called `Result::unwrap()` on an `Err` value: NoWaylandLib
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

Suggested fix:

```suggestion
      --prefix PATH : ${lib.makeBinPath [ jdk25 ]} \
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath finalAttrs.buildInputs}
```

On my machine, this fixed the launcher and it started up properly.
