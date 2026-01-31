From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] anki: fix importing file crash
Date: Sat, 31 Jan 2026 23:05:51 +0000
Message-ID: <481574.rc2750151955@nixpkgs.nixlore.dev>
In-Reply-To: <481574.patch.195698b45cfd@nixpkgs.nixlore.dev>
References: <481574@nixpkgs.nixlore.dev> <481574.patch.195698b45cfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481574#discussion_r2750151955
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -142,9 +144,11 @@ python3Packages.buildPythonApplication rec {
> [...]
>      writableTmpDirAsHomeHook
>      yarn-berry_4.yarnBerryConfigHook
> +
>      imagemagick
>    ]
> -  ++ lib.optional stdenv.hostPlatform.isDarwin swift;
> +  ++ lib.optional stdenv.hostPlatform.isDarwin swift
> +  ++ lib.optional stdenv.hostPlatform.isLinux wrapGAppsHook3;

```suggestion
  # Needed for when Qt uses a system's GTK file picker.
  ++ lib.optional stdenv.hostPlatform.isLinux wrapGAppsHook3;
```
