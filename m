From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tone3000: init at 0.0.12
Date: Sun, 11 Oct 2026 19:43:26 +0000
Message-ID: <571548.rc4242953197@nixpkgs.nixlore.dev>
In-Reply-To: <571548.r5484637150@nixpkgs.nixlore.dev>
References: <571548@nixpkgs.nixlore.dev> <571548.r5484637150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571548#discussion_r4242953197
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tone3000-bin/package.nix b/pkgs/by-name/to/tone3000-bin/package.nix
> @@ -0,0 +1,238 @@
> [...]
> +        "$out/lib/clap/TONE3000.clap" \
> +        "$out/lib/lv2/TONE3000.lv2/libTONE3000.so" \
> +        "$out/lib/vst3/TONE3000.vst3/Contents/${stdenv.hostPlatform.system}/TONE3000.so"; do
> +        patchelf --add-rpath "$runtimeLibraryPath" "$plugin"
> +      done
> +    }
> +    postFixupHooks+=(tone3000AddRuntimeLibraryPath)
> +  '';

```suggestion
    # JUCE dlopen()s these at runtime, so they must be in the RPATH even though
  # they are not all direct NEEDED entries.
  runtimeDependencies = lib.optionals isLinux (
    map lib.getLib [
      alsa-lib
      curl
      fontconfig
      freetype
      gtk3
      libGL
      libx11
      libxcomposite
      libxcursor
      libxext
      libxinerama
      libxrandr
      libxrender
      libjack2
      libsysprof-capture
      libxkbcommon
      pcre2
      util-linux
      webkitgtk_4_1
    ]
  );
```

we can drop patchelf if using runtimeDependencies
