From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] t3code: init at 0.0.15
Date: Tue, 14 Apr 2026 21:28:43 +0000
Message-ID: <497465.rc3082615681@nixpkgs.nixlore.dev>
In-Reply-To: <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
References: <497465@nixpkgs.nixlore.dev> <497465.patch.ea6246af8f42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497465#discussion_r3082615681
X-GitHub-Login: PerchunPak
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

I see there is an upstream error where they forgot to update the version in `package.json`. You should disable `versionCheckHook` for now instead of adding a ton of code.

And looks like upstream changed a lot of files, so these patches will fail in future versions. Try to avoid patches and substitutes as much as possible; patches are hard to maintain.
