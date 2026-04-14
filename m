From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 14 Apr 2026 22:48:59 +0000
Message-ID: <497465.rc3082951219@nixpkgs.nixlore.dev>
In-Reply-To: <497465.rc3082615681@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.rc3082615681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3082951219
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/t3/t3code/package.nix b/pkgs/by-name/t3/t3code/package.nix
> @@ -0,0 +1,255 @@
> [...]
> +          local packageJson="$1"
> +          local currentVersion="$(sed -n 's/.*"version": "\([^"]*\)".*/\1/p' "$packageJson" | head -n1)"
> +          local currentVersionPattern
> +
> +          printf -v currentVersionPattern '"version": "%s"' "$currentVersion"
> +
> +          substituteInPlace "$packageJson" \
> +            --replace-fail "$currentVersionPattern" '"version": "${finalAttrs.version}"'

Done. I dropped the downstream package.json rewrites and removed `versionCheckHook`; the only remaining source patch is the Vite localhost fix. This does leave the upstream embedded CLI version at `0.0.14` until they correct it upstream.
