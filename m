From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vibe-audio-visualizer: init at 3.0.0
Date: Sun, 22 Mar 2026 17:30:12 +0000
Message-ID: <495129.rc2971808066@nixpkgs.nixlore.dev>
In-Reply-To: <495129.patch.d1a622bdf06f@nixpkgs.nixlore.dev>
References: <495129@nixpkgs.nixlore.dev> <495129.patch.d1a622bdf06f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495129#discussion_r2971808066
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/vibe-audio-visualizer/package.nix b/pkgs/by-name/vi/vibe-audio-visualizer/package.nix
> @@ -0,0 +1,70 @@
> [...]
> +  ];
> +
> +  # tests require a gpu (which requires `hardware.graphics.enable = true`)
> +  doCheck = false;
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/vibe \
> +      --suffix LD_LIBRARY_PATH : ${

Can we use patchelf instead?
