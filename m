From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terminal-toys: cleanup
Date: Fri, 01 Aug 2025 03:52:07 +0000
Message-ID: <429480.rc2246839533@nixpkgs.nixlore.dev>
In-Reply-To: <429480.rc2246837458@nixpkgs.nixlore.dev>
References: <429480@nixpkgs.nixlore.dev> <429480.rc2246837458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429480#discussion_r2246839533
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/te/terminal-toys/package.nix b/pkgs/by-name/te/terminal-toys/package.nix
> @@ -17,10 +19,15 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +
> +  passthru.updateScript = nix-update-script { };
> +
>    meta = {
>      description = "Screensavers for your terminal";
>      homepage = "https://github.com/Seebass22/terminal-toys";
> -    changelog = "https://github.com/Seebass22/terminal-toys/blob/${finalAttrs.src.tag}/CHANGELOG.md";
> +    changelog = "https://github.com/Seebass22/terminal-toys/blob/v${finalAttrs.version}/CHANGELOG.md";

In case the upstream drops the `v` prefix in upcoming releases, it's easier to just change `src.tag` to remove the `v` character.
