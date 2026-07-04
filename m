From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] folia-major: init at 0.5.26
Date: Sat, 04 Jul 2026 10:23:49 +0000
Message-ID: <537759.rc3522986466@nixpkgs.nixlore.dev>
In-Reply-To: <537759.rc3522958778@nixpkgs.nixlore.dev>
References: <537759@nixpkgs.nixlore.dev> <537759.rc3522958778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537759#discussion_r3522986466
X-GitHub-Login: chillcicada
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

because the version number has already been [used](https://github.com/chthollyphile/folia-major/blob/main/vite.config.ts#L239), so i think it's unnecessary.

below is how it looks in the program

https://github.com/user-attachments/assets/901f6e7e-aae7-46c1-a88c-22b03146d42f
