From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rssguard: 4.8.6 -> 5.2.5, modernize, add Darwin support
Date: Fri, 16 Oct 2026 16:27:22 +0000
Message-ID: <574680.rc4296878441@nixpkgs.nixlore.dev>
In-Reply-To: <574680.patch.755df5e21170@nixpkgs.nixlore.dev>
References: <574680@nixpkgs.nixlore.dev> <574680.patch.755df5e21170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574680#discussion_r4296878441
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rs/rssguard/package.nix b/pkgs/by-name/rs/rssguard/package.nix
> @@ -2,62 +2,118 @@
> [...]
> -    qt6.wrapQtAppsHook
> +    qt6.qtwebengine
>    ];
>  
> -  # This string must have quotes around Release or the package will break!
> -  # See https://github.com/NixOS/nixpkgs/issues/563621
> -  cmakeBuildType = "\"Release\"";
> +  cmakeFlags =

looking at [the build script](https://github.com/martinrotter/rssguard/blob/5.2.5/resources/scripts/github-actions/build-linux-mac.sh) there are missing items here. 

* `IS_DEBUILD=false`: Seems to link to the stable docs instead of unstable.
* `ENABLE_COMPRESSED_SITEMAP` This will require adding `zlib` to allow .tar.gz objects to be added/imported.
* `ENABLE_ICU` for unicode requires `icu` to the `buildInputs`.
* `ENABLE_MEDIAPLAYER_*` We need to choose the right media player for the right platform.
* `ENABLE_TESTING` We should enable testing so that we can use `doCheck = true;`

```suggestion
  cmakeFlags = [
    (lib.cmakeBool "IS_DEVBUILD" false)
    (lib.cmakeBool "ENABLE_ICU" true)
    (lib.cmakeBool "ENABLE_COMPRESSED_SITEMAP" true)
    (lib.cmakeBool "ENABLE_MEDIAPLAYER_LIBMPV" stdenv.hostPlatform.isLinux)
    (lib.cmakeBool "ENABLE_MEDIAPLAYER_QTMULTIMEDIA" stdenv.hostPlatform.isDarwin)
    (lib.cmakeBool "ENABLE_TESTING" true)
  ] ++
```

I left out `ENABLE_FORCE_BUNDLE_ICONS` as I think it's for appimages but up to you if you want to set it anyways since it's in the upstream release script.
