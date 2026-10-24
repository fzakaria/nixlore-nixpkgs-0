From: "lennartmueh" <lennartmueh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainerr: init at 3.31.0
Date: Sat, 24 Oct 2026 05:04:12 +0000
Message-ID: <577983.rc4366066008@nixpkgs.nixlore.dev>
In-Reply-To: <577983.rc4364143289@nixpkgs.nixlore.dev>
References: <577983@nixpkgs.nixlore.dev> <577983.rc4364143289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577983#discussion_r4366066008
X-GitHub-Login: lennartmueh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ma/maintainerr/package.nix b/pkgs/by-name/ma/maintainerr/package.nix
> @@ -0,0 +1,180 @@
> [...]
> +  meta = {
> +    description = "Rules-based media library maintenance tool for Plex/Jellyfin";
> +    homepage = "https://github.com/Maintainerr/Maintainerr";
> +    changelog = "https://github.com/Maintainerr/Maintainerr/releases/tag/${finalAttrs.src.tag}";
> +    license = lib.licenses.mit;
> +    maintainers = with lib.maintainers; [ kiriwalawren ];
> +    mainProgram = "maintainerr";
> +    platforms = lib.platforms.linux;

That action builds the CI's dev shell not the package. Setting `meta.platforms = lib.platforms.linux;` also tells CI to only build it on linux.

> What would be the process for verifying if it works on darwin if the author does not own a Mac?

You could ask a Darwin user to review, but I wouldn't bother then. For that reason, packages are underrepresented on Darwin which is a bit sad but no huge problem.

`meta.platforms` states [what is supported](https://github.com/NixOS/nixpkgs/blob/master/doc/stdenv/meta.chapter.md#platforms-var-meta-platforms) by you as the maintainer.

I was mainly asking because I was curious, it's perfectly fine this way.
