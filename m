From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazyworktree: add shell completions
Date: Mon, 26 Jan 2026 14:50:45 +0000
Message-ID: <484000.rc2727913519@nixpkgs.nixlore.dev>
In-Reply-To: <484000.patch.0dcb98ef2c0e@nixpkgs.nixlore.dev>
References: <484000@nixpkgs.nixlore.dev> <484000.patch.0dcb98ef2c0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484000#discussion_r2727913519
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/lazyworktree/package.nix b/pkgs/by-name/la/lazyworktree/package.nix
> @@ -34,6 +34,11 @@ buildGoModule (finalAttrs: {
>    postInstall = ''
>      install -Dm444 shell/functions.shell -t $out/share/lazyworktree
>      installManPage lazyworktree.1
> +

```suggestion
  '' + lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
```
