From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] musescore-evolution: init at 3.7.0
Date: Mon, 19 Jan 2026 10:15:09 +0000
Message-ID: <478650.rc2704115377@nixpkgs.nixlore.dev>
In-Reply-To: <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
References: <478650@nixpkgs.nixlore.dev> <478650.patch.6f9dccc89ff8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478650#discussion_r2704115377
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/musescore-evolution/package.nix b/pkgs/by-name/mu/musescore-evolution/package.nix
> @@ -0,0 +1,245 @@
> [...]
> +
> +  # On Linux, let CMake + wrapQtAppsHook install/wrap "mscore", then rename it
> +  # and adjust the .desktop file so it doesn't clash with the main musescore package.
> +  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
> +    # 1) Rename binary
> +    if [ -x "$out/bin/mscore" ]; then
> +      mv "$out/bin/mscore" "$out/bin/mscore-evo"
> +    fi

```suggestion
    mv "$out/bin/mscore" "$out/bin/mscore-evo"
```
