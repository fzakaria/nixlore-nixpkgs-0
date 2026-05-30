From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polymc: init at 8.2-unstable-2026-10-29
Date: Sat, 30 May 2026 16:25:17 +0000
Message-ID: <461881.rc3329001935@nixpkgs.nixlore.dev>
In-Reply-To: <461881.rc3328990704@nixpkgs.nixlore.dev>
References: <461881@nixpkgs.nixlore.dev> <461881.rc3328990704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461881#discussion_r3329001935
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polymc-unwrapped/package.nix b/pkgs/by-name/po/polymc-unwrapped/package.nix
> @@ -0,0 +1,143 @@
> [...]
> +  cmakeFlags = [
> +    "-GNinja"
> +    "-DLauncher_QT_VERSION_MAJOR=${lib.versions.major kdePackages.qtbase.version}"
> +    "-DLauncher_BUILD_PLATFORM=nixpkgs"
> +  ]
> +  ++ lib.optionals enableLTO [ "-DENABLE_LTO=on" ]
> +  ++ lib.optionals (msaClientID != null) [ "-DLauncher_MSA_CLIENT_ID=${msaClientID}" ]
> +  ++ lib.optionals msaRequired [ "-DLauncher_STRICT_DRM=on" ];

Update from actually building this on `aarch64-darwin`: eval is fixed, but these flags **aren't sufficient to build**. PolyMC's `launcher/CMakeLists.txt:1016` unconditionally does a `file(DOWNLOAD …)` of `Sparkle-2.1.0.tar.xz` inside `if(APPLE)`, which fails in the sandbox:

```
CMake Error at launcher/CMakeLists.txt:1016 (file):
  file DOWNLOAD cannot compute hash on failed download
    from url: "https://github.com/sparkle-project/Sparkle/releases/download/2.1.0/Sparkle-2.1.0.tar.xz"
```

There's no option to disable it (`MACOSX_SPARKLE_UPDATE_FEED_URL` only blanks the appcast feed; the framework is still downloaded + linked). `MACOSX_SPARKLE_DOWNLOAD_URL`/`MACOSX_SPARKLE_SHA256` are cache vars though, so it can be vendored as a fixed-output `fetchurl` and pointed at via `file://`:

```nix
"-DMACOSX_SPARKLE_DOWNLOAD_URL=file://${sparkle}"
```

where `sparkle = fetchurl { url = "…/Sparkle-2.1.0.tar.xz"; hash = "sha256-v2rByqn40yHVeEhZyI2odPKEEvN/sye8IbexTF1h75Q="; }` (matches the SHA256 pinned in `CMakeLists.txt`). I'm testing that locally now and will follow up with whether it produces a working `.app`.

If vendoring Sparkle is more than you want to take on in this PR, I'd suggest keeping `lib.platforms.darwin` but adding `badPlatforms = lib.platforms.darwin;` — that keeps it eval-clean and signals "darwin is intended but currently broken" rather than unsupported, so it's easy to flip on once the build is sorted.
