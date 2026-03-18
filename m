From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] compress-pptx: init at 1.3.1
Date: Wed, 18 Mar 2026 16:47:29 +0000
Message-ID: <496652.rc2954834470@nixpkgs.nixlore.dev>
In-Reply-To: <496652.patch.a670cfb10050@nixpkgs.nixlore.dev>
References: <496652@nixpkgs.nixlore.dev> <496652.patch.a670cfb10050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496652#discussion_r2954834470
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/compress-pptx/package.nix b/pkgs/by-name/co/compress-pptx/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +  };
> +
> +  build-system = with python3Packages; [ uv-build ];
> +
> +  dependencies = with python3Packages; [
> +    ffmpeg-progress-yield
> +    tqdm
> +  ];

Consider adding a minimal install-time smoke check (e.g. `postInstallCheck` running `compress-pptx --help` or similar). This helps catch missing runtime executables/wrapping issues early in CI for CLI-only Python applications.
