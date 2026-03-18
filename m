From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-pptx: init at 1.3.1
Date: Wed, 18 Mar 2026 16:47:28 +0000
Message-ID: <496652.rc2954834396@nixpkgs.nixlore.dev>
In-Reply-To: <496652.patch.a670cfb10050@nixpkgs.nixlore.dev>
References: <496652@nixpkgs.nixlore.dev> <496652.patch.a670cfb10050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496652#discussion_r2954834396
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compress-pptx/package.nix b/pkgs/by-name/co/compress-pptx/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    tqdm
> +  ];
> +
> +  buildInputs = with pkgs; [
> +    ffmpeg
> +    imagemagick
> +  ];
> +

`ffmpeg`/`imagemagick` are runtime requirements, but they are not guaranteed to be on `PATH` when users run `$out/bin/compress-pptx`. Please wrap the installed program (e.g. via `preFixup` + `makeWrapperArgs+=(--prefix PATH : ...)`) so it reliably finds these executables in a pure environment.
