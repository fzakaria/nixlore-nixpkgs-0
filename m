From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vibe-audio-visualizer: init at 3.0.0
Date: Sat, 28 Feb 2026 20:49:18 +0000
Message-ID: <495129.rc2867875073@nixpkgs.nixlore.dev>
In-Reply-To: <495129.patch.d1a622bdf06f@nixpkgs.nixlore.dev>
References: <495129@nixpkgs.nixlore.dev> <495129.patch.d1a622bdf06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495129#discussion_r2867875073
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vibe-audio-visualizer/package.nix b/pkgs/by-name/vi/vibe-audio-visualizer/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +    mesa
> +  ];
> +
> +  # tests require a gpu (which requires `hardware.graphics.enable = true`)
> +  doCheck = false;
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/${finalAttrs.meta.mainProgram} --suffix LD_LIBRARY_PATH : ${builtins.toString (lib.makeLibraryPath finalAttrs.buildInputs)}

```suggestion
    wrapProgram $out/bin/vibe \
      --suffix LD_LIBRARY_PATH : ${builtins.toString (lib.makeLibraryPath finalAttrs.buildInputs)}
```

adding everything to LD_LIBRARY_PATH is ugly, please reduce that to the required files
