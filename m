From: "khaneliman" <khaneliman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc4: init at 3.0.24-unstable-2026-10-07
Date: Thu, 08 Oct 2026 14:55:34 +0000
Message-ID: <558714.rc4220534491@nixpkgs.nixlore.dev>
In-Reply-To: <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
References: <558714@nixpkgs.nixlore.dev> <558714.patch.f197dd824fd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558714#discussion_r4220534491
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vl/vlc4/package.nix b/pkgs/by-name/vl/vlc4/package.nix
> @@ -0,0 +1,553 @@
> [...]
> +  ++ optionals waylandSupport [
> +    wayland
> +    wayland-protocols
> +  ]
> +  ++ optionals withQt6 [
> +    qtEnv
> +    qt6.qtbase
> +  ];

suggestion (non-blocking): `qtEnv` is only needed for configure's `qmake6` queries, and it's already in `nativeBuildInputs`. Without it in `buildInputs`, `wrapQtAppsHook` no longer adds its paths to the wrapper, so the filtering loop below can go. [idescriptor](https://github.com/NixOS/nixpkgs/blob/dc34ca0413e91163e0007a09d77b4f2caf7465bd/pkgs/by-name/id/idescriptor/package.nix#L68-L69), the other `qt6.env` user, also keeps its env out of `buildInputs` and only references its paths.

```suggestion
  ++ optionals withQt6 [ qt6.qtbase ];
```
