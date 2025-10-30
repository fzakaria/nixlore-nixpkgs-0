From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wl-shimeji: init at 0.0.2-unstable-2025-10-28
Date: Thu, 30 Oct 2025 16:57:33 +0000
Message-ID: <456583.rc2478854603@nixpkgs.nixlore.dev>
In-Reply-To: <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
References: <456583@nixpkgs.nixlore.dev> <456583.patch.5f4796e60ee1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456583#discussion_r2478854603
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wl/wl-shimeji/package.nix b/pkgs/by-name/wl/wl-shimeji/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +    which
> +    python3
> +    makeWrapper
> +  ];
> +  buildInputs = [
> +    wayland
> +    libarchive
> +  ];

if you enable `strictDeps`, you'll see that you get some of these wrong: `wayland*` and Libarchive are all used as libraries, not as executables
```suggestion
  nativeBuildInputs = [
    pkg-config
    which
    python3
  ];
  buildInputs = [
    wayland
    wayland-protocols
    wayland-scanner
    uthash
    libarchive
    (python3.withPackages (ps: [ ps.pillow ]))
  ];
```
\+ Python env in `buildInputs` will be needed by `patchShebangs`, so you don't need `makeWrapper`
