From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crow-translate: 3.1.0 -> 4.0.2
Date: Fri, 12 Sep 2025 13:35:08 +0000
Message-ID: <441512.rc2344285430@nixpkgs.nixlore.dev>
In-Reply-To: <441512.patch.c158b6865ff5@nixpkgs.nixlore.dev>
References: <441512@nixpkgs.nixlore.dev> <441512.patch.c158b6865ff5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441512#discussion_r2344285430
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cr/crow-translate/package.nix b/pkgs/by-name/cr/crow-translate/package.nix
> @@ -5,65 +5,86 @@
> [...]
> +    tesseract5
> +    qt6.qtbase
> +    qt6.qtmultimedia
> +    qt6.qtscxml
> +    qt6.qtspeech
> +    fmt
> +    spdlog
> +    onnxruntime

It would be nice if users can choose whether or not to enable piper:

```nix
  buildInputs = [
    # ...
  ]
  ++ lib.optionals finalAttrs.passthru.withPiper [
    onnxruntime
  ];
```

And then:

```nix
  cmakeFlags = [
    (lib.cmakeBool "ONNXRuntime_USE_STATIC" false)
    (lib.cmakeFeature "WITH_PIPER_TTS" (if finalAttrs.passthru.withPiper then "ON" else "OFF"))
  ];
```

Which slightly improves the build time (`~10s less`) and saves us a couple of MB:

- Closure size is reduced by `~80 MiB`
- NAR size goes from `23.74 MiB` to `5.36 MiB`

**Notes:**

- When `WITH_PIPER_TTS` is disabled, the build tries to download and compile onnxruntime for some reason, unless `ONNXRuntime_USE_STATIC` is also disabled.
- The conditions can be inputs. I'm just experimenting with `finalAttrs.passthru`, which is nice if you want to override the package since all you'd need to use is `overrideAttrs`
- This is more of a personal nit than a blocking suggestion
