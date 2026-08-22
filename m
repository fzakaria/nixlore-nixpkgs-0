From: "samiser" <samiser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] umbriel, xdg-desktop-portal-umbriel, nixos/umbriel: init
Date: Sat, 22 Aug 2026 00:38:02 +0000
Message-ID: <555208.rc3834588103@nixpkgs.nixlore.dev>
In-Reply-To: <555208.patch.d162ddfb1d06@nixpkgs.nixlore.dev>
References: <555208@nixpkgs.nixlore.dev> <555208.patch.d162ddfb1d06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555208#discussion_r3834588103
X-GitHub-Login: samiser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/um/umbriel/package.nix b/pkgs/by-name/um/umbriel/package.nix
> @@ -0,0 +1,96 @@
> [...]
> +
> +  postInstall = ''
> +    if [ -f "$out/share/wayland-sessions/umbriel.desktop" ]; then
> +      substituteInPlace "$out/share/wayland-sessions/umbriel.desktop" \
> +        --replace-fail 'Exec=start-umbriel' "Exec=$out/bin/start-umbriel"
> +    fi
> +    wrapProgram $out/bin/umbriel \
> +      --prefix PATH : ${lib.makeBinPath [ xwayland-satellite ]} \

```suggestion
      --prefix PATH : ${lib.makeBinPath [ xwayland-satellite ]}
```
