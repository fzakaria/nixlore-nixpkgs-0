From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] omp: init at 18.1.17
Date: Mon, 24 Aug 2026 14:50:37 +0000
Message-ID: <552262.rc3844610513@nixpkgs.nixlore.dev>
In-Reply-To: <552262@nixpkgs.nixlore.dev>
References: <552262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552262#discussion_r3844610513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/oh/oh-my-pi/package.nix b/pkgs/by-name/oh/oh-my-pi/package.nix
> @@ -0,0 +1,246 @@
> [...]
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    echo "Building pi-natives"
> +    cargo build --release -p pi-natives ${lib.optionalString withWaylandScreencast "--features wayland-pipewire"}
> +    install -Dm755 "target/release/${nativeLibrary}" \

```suggestion
    install -Dm755 "target/release/libpi_natives${stdenv.hostPlatform.extensions.sharedLibrary}" \
```
