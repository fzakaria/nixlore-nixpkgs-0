From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] rust: 1.99.1 -> 1.100.0
Date: Sun, 15 Nov 2026 12:03:35 +0000
Message-ID: <586088.rc4578277720@nixpkgs.nixlore.dev>
In-Reply-To: <586088.rc4564136794@nixpkgs.nixlore.dev>
References: <586088@nixpkgs.nixlore.dev> <586088.rc4564136794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586088#discussion_r4578277720
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/rustc.nix b/pkgs/development/compilers/rust/rustc.nix
> @@ -106,12 +106,6 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>      );
>      RUSTDOCFLAGS = "-A rustdoc::broken-intra-doc-links";
> -  }
> -  // lib.optionalAttrs ((lib.versions.majorMinor rustc.version) == "1.99") {
> -    # https://github.com/rust-lang/rust/issues/161742
> -    # https://github.com/rust-lang/rust/issues/163272
> -    # Default in built rustc is patched, still need to override the one from the unpatched prebuilt binaries
> -    RUST_MIN_STACK = 17 * 1024 * 1024;

For *whatever* it's worth, with the envvar added back, I can confirm that `rustc`, `cargo`, `rustfmt`, `clippy`, `fd` and `ripgrep` all build fine on powerpc64-linux. `wezterm` is almost fine, just a single test failure that I'm willing to blame on "nobody has tested this on BE, so smth unexpected is happening there".

```
snapshot!(cluster_and_shape(&render_metrics, &mut glyph_cache, &style, &font,
deaf_man_medium_light_skin_tone), "
[
    GlyphPosition {
        glyph_idx: 2712,
        num_cells: 2,
        x_offset: 0.0,
        bearing_x: 0.0,
        bitmap_pixel_width: 16,
    },
]
");

Assertion Failure!

Expected string to match inline snapshot

    Difference:
    
  
  [
      GlyphPosition {
          glyph_idx: 2712,
          num_cells: 2,
          x_offset: 0.0,
          bearing_x: 0.0,
-         bitmap_pixel_width: 16,
+         bitmap_pixel_width: 0,
      },
  ]
```

`firefox` lacks official support for the platform and would need sloppy patches, and `pkgsStatic.*` would take me too long to build.
