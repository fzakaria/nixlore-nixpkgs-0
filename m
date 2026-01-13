From: "lafrenierejm" <lafrenierejm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] argonaut: init at 2.14.1
Date: Tue, 13 Jan 2026 06:52:41 +0000
Message-ID: <474068.rc2685079972@nixpkgs.nixlore.dev>
In-Reply-To: <474068.patch.bfdb4e398ce6@nixpkgs.nixlore.dev>
References: <474068@nixpkgs.nixlore.dev> <474068.patch.bfdb4e398ce6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474068#discussion_r2685079972
X-GitHub-Login: lafrenierejm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/argonaut/package.nix b/pkgs/by-name/ar/argonaut/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  pkgs,
> +  lib,
> +  fetchFromGitHub,
> +  testers,
> +  argonaut,
> +}:
> +
> +pkgs.buildGoModule (finalAttrs: {

Since this is the only time `pkgs` is used, it's worth replacing the `pkgs` parameter with `buildGoModule` directly. Then you can update this line:


```suggestion
buildGoModule (finalAttrs: {
```
