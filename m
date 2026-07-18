From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc2dash: init at 3.1.0
Date: Sat, 18 Jul 2026 17:59:41 +0000
Message-ID: <539078.rc3608885616@nixpkgs.nixlore.dev>
In-Reply-To: <539078.rc3608160255@nixpkgs.nixlore.dev>
References: <539078@nixpkgs.nixlore.dev> <539078.rc3608160255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539078#discussion_r3608885616
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/doc2dash/package.nix b/pkgs/by-name/do/doc2dash/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +  meta = {
> +    changelog = "https://github.com/hynek/doc2dash/releases/tag/${finalAttrs.src.tag}";
> +    description = "Create docsets for Dash.app-compatible API browsers";
> +    homepage = "https://doc2dash.hynek.me";
> +    license = with lib.licenses; [ mit ];
> +    maintainers = [ lib.maintainers.pyrox0 ];
> +    mainProgram = "doc2dash";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

I see. Both `buildPythonApplication` and `buildPythonPackage` default to `meta.platforms` of the used Python package, as per <https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/python.section.md>. I have also manually confirmed this on a Python application without explicit `meta.platforms`, where `meta.platforms` then evaluates to linux, darwin, windows and freebsd (in all their respective architectures).
