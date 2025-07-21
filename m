From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mkwebfont: init at 0.2.0-alpha10
Date: Mon, 21 Jul 2025 06:26:55 +0000
Message-ID: <427063.rc2218306451@nixpkgs.nixlore.dev>
In-Reply-To: <427063.patch.5b33b54dbb88@nixpkgs.nixlore.dev>
References: <427063@nixpkgs.nixlore.dev> <427063.patch.5b33b54dbb88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427063#discussion_r2218306451
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mk/mkwebfont/package.nix b/pkgs/by-name/mk/mkwebfont/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  passthru.tests.version = testers.testVersion { package = mkwebfont; };
> +
> +  meta = {
> +    description = "Simple tool for turning .ttf/.otf files into webfonts";
> +    mainProgram = "mkwebfont";
> +    homepage = "https://github.com/Lymia/mkwebfont";
> +    changelog = "https://github.com/Lymia/mkwebfont/raw/v${version}/RELEASES.md";

```suggestion
    changelog = "https://github.com/Lymia/mkwebfont/blob/${finalAttrs.src.rev}/RELEASES.md";
```
1. Usually web-rendered changelogs are preferred
2. `src.rev` is a bit more reliable (for cases when you need to package a commit outside of the tag); the src will have that attr populated anyway
