From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folia-major: init at 0.5.26
Date: Sat, 04 Jul 2026 09:55:45 +0000
Message-ID: <537759.rc3522958778@nixpkgs.nixlore.dev>
In-Reply-To: <537759.patch.2c9bd5b0a7b7@nixpkgs.nixlore.dev>
References: <537759@nixpkgs.nixlore.dev> <537759.patch.2c9bd5b0a7b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537759#discussion_r3522958778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fo/folia-major/package.nix b/pkgs/by-name/fo/folia-major/package.nix
> @@ -0,0 +1,115 @@
> [...]
> +  # workaround for https://github.com/electron/electron/issues/31121
> +  postPatch = ''
> +    substituteInPlace electron/main.cjs \
> +      --replace-fail "process.resourcesPath" "'$out/lib/folia-major/resources'"
> +
> +    substituteInPlace vite.config.ts \
> +      --replace-fail "git rev-parse --short HEAD" "echo unknown" \
> +      --replace-fail "git rev-parse --abbrev-ref HEAD" "echo main"

Why not write here the version number instead?
