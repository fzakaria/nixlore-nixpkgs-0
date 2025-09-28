From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cdvd: init at 0-unstable-2026-09-19
Date: Sun, 28 Sep 2025 19:27:17 +0000
Message-ID: <444436.rc2386292195@nixpkgs.nixlore.dev>
In-Reply-To: <444436.rc2384407063@nixpkgs.nixlore.dev>
References: <444436@nixpkgs.nixlore.dev> <444436.rc2384407063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444436#discussion_r2386292195
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cd/cdvd/package.nix b/pkgs/by-name/cd/cdvd/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  buildInputs = [ ncurses ];
> +
> +  nativeBuildInputs = [ tinyxxd ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    install -D dvd $out/bin/${finalAttrs.meta.mainProgram}

The problem is that the executable name isn't supposed to be `dvd`, but rather `cdvd`.
