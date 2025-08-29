From: "vv01f" <vv01f@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] raccoin: init at 0.2.0
Date: Fri, 29 Aug 2025 00:35:31 +0000
Message-ID: <437949.rc2308849523@nixpkgs.nixlore.dev>
In-Reply-To: <437949.rc2307884469@nixpkgs.nixlore.dev>
References: <437949@nixpkgs.nixlore.dev> <437949.rc2307884469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437949#discussion_r2308849523
X-GitHub-Login: vv01f
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ra/raccoin/package.nix b/pkgs/by-name/ra/raccoin/package.nix
> @@ -0,0 +1,103 @@
> [...]
> +  #checkPhase = ''
> +  #  cargo test --lib -- --nocapture
> +  #'';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/raccoin \
> +      --set-default SLINT_BACKEND winit \
> +      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath allDeps}

although your suggestions are generally very helpful, just this one caused me quite some headache.
after some local guessing (step by step adding deps again here to avoid the binary panicking) I come to a working solution again with

```
    wrapProgram $out/bin/raccoin \
      --set-default SLINT_BACKEND winit \
      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libxkbcommon xorg.libX11 fontconfig ]}
```

the `libxkbcommon` for some reason is not in the correct path (?) without this and the resulting binary would panick:

```
thread 'main' panicked at /build/cargo-vendor-dir/xkbcommon-dl-0.4.2/src/x11.rs:59:28: Library libxkbcommon-x11.so could not be loaded. note: run with RUST_BACKTRACE=1 environment variable to display a backtrace
```

and also

```
thread 'main' panicked at /build/raccoin-0.2.0-vendor/tiny-xlib-0.2.2/src/lib.rs:412:36:
failed to load Xlib: Custom { kind: Other, error: "failed to load Xlib: libX11.so: cannot open shared object file: No such file or directory" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

as well as

```
Error opening libfontconfig.so.1: libfontconfig.so.1: cannot open shared object file: No such file or directory
```

fearing I am missing another secret to all of this magic.
dumping the whole list in there worked fine comparably and that was the reason to group the dependencies in one place. on the other side a smaller list is nicer (I try this currently), but the risk is that a function call causes a crash that was not invoked while manual testing of the GUI. 

maybe you have a better idea than me again.
