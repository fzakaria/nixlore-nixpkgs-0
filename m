From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-pptx: init at 1.3.1
Date: Wed, 18 Mar 2026 16:47:28 +0000
Message-ID: <496652.rc2954834428@nixpkgs.nixlore.dev>
In-Reply-To: <496652.patch.a670cfb10050@nixpkgs.nixlore.dev>
References: <496652@nixpkgs.nixlore.dev> <496652.patch.a670cfb10050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496652#discussion_r2954834428
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compress-pptx/package.nix b/pkgs/by-name/co/compress-pptx/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    ffmpeg
> +    imagemagick
> +  ];
> +
> +  # Better with a patch or just submit an upstream PR?
> +  postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace 'uv_build>=0.8.14,<0.9.0' 'uv_build>=0.8.14,<1.0.0'

`substituteInPlace` here uses `--replace` instead of `--replace-fail`, which can silently do nothing if upstream changes formatting and then leave an incompatible `uv_build` constraint (nixpkgs currently ships `uv-build` 0.10.0). Use `--replace-fail` and consider rewriting the build-system requirement to match the packaged version (e.g. `uv_build==${uv-build.version}`) to avoid future breakage when `uv-build` updates.
