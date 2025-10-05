From: "CHN-beta" <CHN-beta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warp-terminal-preview: init at 0.2025.10.01.08.12.preview_02
Date: Sun, 05 Oct 2025 17:45:15 +0000
Message-ID: <448644.rc2404589096@nixpkgs.nixlore.dev>
In-Reply-To: <448644.patch.2581286edcc1@nixpkgs.nixlore.dev>
References: <448644@nixpkgs.nixlore.dev> <448644.patch.2581286edcc1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448644#discussion_r2404589096
X-GitHub-Login: CHN-beta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/wa/warp-terminal-preview/package.nix b/pkgs/by-name/wa/warp-terminal-preview/package.nix
> @@ -0,0 +1,132 @@
> [...]
> +      runHook preInstall
> +
> +      mkdir $out
> +      cp -r opt usr/* $out
> +
> +    ''
> +    + lib.optionalString waylandSupport ''
> +      wrapProgram $out/bin/warp-terminal-preview --set WARP_ENABLE_WAYLAND 1

Would it be possible to enable Wayland support at runtime (e.g. by checking environment variable `WAYLAND_DISPLAY` ), instead of setting it at build time?
