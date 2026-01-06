From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/69] treewide: move python packages I maintain to finalAttrs
Date: Tue, 06 Jan 2026 20:58:19 +0000
Message-ID: <476981.rc2666271267@nixpkgs.nixlore.dev>
In-Reply-To: <476981.patch.958b88cca6a9@nixpkgs.nixlore.dev>
References: <476981@nixpkgs.nixlore.dev> <476981.patch.958b88cca6a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476981#discussion_r2666271267
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/autotrash/package.nix b/pkgs/by-name/au/autotrash/package.nix
> @@ -41,11 +41,11 @@ python3Packages.buildPythonPackage rec {
>      description = "Tool to automatically purge old trashed files";
>      license = lib.licenses.gpl3Plus;
>      homepage = "https://bneijt.nl/pr/autotrash";
> -    changelog = "https://github.com/bneijt/autotrash/releases/tag/${version}";
> +    changelog = "https://github.com/bneijt/autotrash/releases/tag/${finalAttrs.version}";

It's more idiomatic to do:
```suggestion
    changelog = "https://github.com/bneijt/autotrash/releases/tag/${finalAttrs.src.tag}";
```
(at least when the `src` has a `tag` attr, as in this case)


In this package `tag == version` anyway, but elsewhere they are often subtly different.
