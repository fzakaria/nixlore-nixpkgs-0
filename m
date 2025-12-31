From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 13:26:54 +0000
Message-ID: <475183.rc2655402392@nixpkgs.nixlore.dev>
In-Reply-To: <475183.patch.bd6f98bad956@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.patch.bd6f98bad956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655402392
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/readme.md b/pkgs/applications/editors/jetbrains/readme.md
> @@ -35,31 +35,28 @@ fetchurl {
> [...]
>  
>  ## How to add an IDE:
> - - Make dummy entries in `bin/versions.json` (make sure to set the version to something older than the real one)
> - - Run `bin/update_bin.py`
> - - Add an entry in `ides.json`
> - - Add an entry in `default.nix`
> + - Add a new derivation in `ides/`
> + - Add an entry to the URL templates in `updater/url-templates.json`

This path is wrong, I assume you mean:

```suggestion
 - Add an entry to the URL templates in `updater/updateInfo.json`.
```
