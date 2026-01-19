From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Mon, 19 Jan 2026 10:14:28 +0000
Message-ID: <478650.rc2704113045@nixpkgs.nixlore.dev>
In-Reply-To: <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev> <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#discussion_r2704113045
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
> @@ -0,0 +1,245 @@
> [...]
> +    # qt5.qtwebengine # Avoid depending on insecure QtWebEngine (and having to compile it (huge))
> +    # Because we don't use this, we need to patch the CMakeLists and install scripts to not try to bundle it.
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isLinux [
> +    alsa-lib
> +  ];
> +
> +  # Patch out QtWebEngine and Qt resource installation/bundling.

```suggestion
  ]
  ++ lib.optionals stdenv.hostPlatform.isLinux [
    alsa-lib
  ];

  # Avoid depending on insecure QtWebEngine (and having to compile it (huge))
  # Because we don't use this, we need to patch the CMakeLists and install scripts to not try to bundle it.
```
