From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] jetbrains: idea-oss, pycharm-oss: 2025.1.1.1 -> 2025.3.1
Date: Tue, 23 Dec 2025 00:55:30 +0000
Message-ID: <470774.rc2641624506@nixpkgs.nixlore.dev>
In-Reply-To: <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
References: <470774@nixpkgs.nixlore.dev> <470774.patch.cea11ca72938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470774#discussion_r2641624506
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/source/build.nix b/pkgs/applications/editors/jetbrains/source/build.nix
> @@ -190,33 +174,35 @@ let
> [...]
>      path = fetchurl {
> -      urls = map (url: "${url}/${entry.url}") repositories;
> +      urls = lib.flatten (
> +        map (url: [
> +          "https://cache-redirector.jetbrains.com/${url}/${entry.url}"
> +          "https://${url}/${entry.url}"
> +        ]) repositories
> +      );

In this case, I think you can `concatMap` instead of `flatten (map)`.

In other cases, it may be better to reach for `concatLists` before resorting to `flatten`

```suggestion
      urls = lib.concatMap (url: [
        "https://cache-redirector.jetbrains.com/${url}/${entry.url}"
        "https://${url}/${entry.url}"
      ]) repositories;
```
