From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wayland-bongocat: init at 1.2.1
Date: Fri, 01 Aug 2025 01:23:00 +0000
Message-ID: <429989.rc2246681774@nixpkgs.nixlore.dev>
In-Reply-To: <429989.patch.d51ae0f79a29@nixpkgs.nixlore.dev>
References: <429989@nixpkgs.nixlore.dev> <429989.patch.d51ae0f79a29@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429989#discussion_r2246681774
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/wayland-bongocat/package.nix b/pkgs/by-name/wa/wayland-bongocat/package.nix
> @@ -0,0 +1,71 @@
> [...]
> +    # Ensure that the Makefile has the correct directory with the Wayland protocols
> +    export WAYLAND_PROTOCOLS_DIR="${wayland-protocols}/share/wayland-protocols"
> +
> +    # Compile with all optimizations (Longer compile time, improved performance)
> +    make release
> +
> +    runHook postBuild
> +  '';

```suggestion
  # Ensure `Makefile` has the correct directory with the Wayland protocols
  preBuild = ''
    export WAYLAND_PROTOCOLS_DIR="${wayland-protocols}/share/wayland-protocols"
  '';

  makeFlags = [ "release" ];
```
