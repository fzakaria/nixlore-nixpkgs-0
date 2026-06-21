From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Sun, 21 Jun 2026 14:47:08 +0000
Message-ID: <533880.rc3448594844@nixpkgs.nixlore.dev>
In-Reply-To: <533880.rc3448589405@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.rc3448589405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3448594844
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
> @@ -0,0 +1,101 @@
> [...]
> +    ${python3Packages.python.interpreter} test.py || true
> +    runHook postCheck
> +  '';
> +
> +  preFixup = ''
> +    makeWrapperArgs+=(
> +      --prefix PATH : ${lib.makeBinPath [ git ]}
> +    )

`wrapQtAppsHook` is doing nothing for `buildPythonApplication`, since it skips all shell script and only wrap ELF binaries. (`buildPythonApplication`'s entry point is a script)
