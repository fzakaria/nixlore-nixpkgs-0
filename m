From: "N4CH723HR3R" <N4CH723HR3R@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emissary: include necessary dynamic library guis, and 0.3.1 -> 0.4.0
Date: Sat, 18 Apr 2026 10:01:56 +0000
Message-ID: <510027.rc3104971921@nixpkgs.nixlore.dev>
In-Reply-To: <510027.patch.e375f3d7edd3@nixpkgs.nixlore.dev>
References: <510027@nixpkgs.nixlore.dev> <510027.patch.e375f3d7edd3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510027#discussion_r3104971921
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
> @@ -2,38 +2,62 @@
> [...]
> +    wrapProgram $out/bin/emissary-cli \
> +      --prefix LD_LIBRARY_PATH : ${
> +        lib.makeLibraryPath [
> +          wayland
> +          libxkbcommon
> +          libx11
> +        ]
> +      }

```suggestion
  postInstall = lib.optionalString stdenv.targetPlatform.isLinux ''
    patchelf $out/bin/${finalAttrs.meta.mainProgram} \
      --add-rpath ${lib.makeLibraryPath [
          wayland
          libxkbcommon
          libx11
        ]
      }
```

i havent checked if this works, i typed it via github as a suggestion :)
