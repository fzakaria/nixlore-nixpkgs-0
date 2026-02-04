From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] citron-emu: init at version 0.12.25
Date: Wed, 04 Feb 2026 17:13:59 +0000
Message-ID: <482846.rc2765085933@nixpkgs.nixlore.dev>
In-Reply-To: <482846.rc2751993301@nixpkgs.nixlore.dev>
References: <482846@nixpkgs.nixlore.dev> <482846.rc2751993301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482846#discussion_r2765085933
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/citron-emu/package.nix b/pkgs/by-name/ci/citron-emu/package.nix
> @@ -0,0 +1,207 @@
> [...]
> +  '';
> +
> +  postInstall = ''
> +    install -Dm444 $src/dist/72-citron-input.rules $out/lib/udev/rules.d/72-citron-input.rules
> +  '';
> +
> +  passthru = {
> +    withOptimsation = callPackage ./package.nix (args // { withOptitmization = true; });

AFAIK test outputs are not cached by hydra. Does this buy us anything when users can just do `citron-emu.override { withOptimisation = true; }` themselves?
