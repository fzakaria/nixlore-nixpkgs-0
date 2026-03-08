From: "GetPsyched" <GetPsyched@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Sun, 08 Mar 2026 06:47:40 +0000
Message-ID: <497465.rc2901441028@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r2901441028
X-GitHub-Login: GetPsyched
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,193 @@
> [...]
> +        apps/server/package.json \
> +        apps/web/package.json \
> +        packages/contracts/package.json \
> +        packages/shared/package.json
> +      do
> +        substituteInPlace "$packageJson" \
> +          --replace-fail '"prepare": "effect-language-service patch",' '"prepare": "true",'
> +      done

This should be in `postPatch`, not `buildPhase`
