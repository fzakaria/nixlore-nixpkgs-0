From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moribito: init at 0.2.6
Date: Mon, 15 Sep 2025 15:01:39 +0000
Message-ID: <443173.rc2349302817@nixpkgs.nixlore.dev>
In-Reply-To: <443173.patch.2c837c087e4a@nixpkgs.nixlore.dev>
References: <443173@nixpkgs.nixlore.dev> <443173.patch.2c837c087e4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443173#discussion_r2349302817
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moribito/package.nix b/pkgs/by-name/mo/moribito/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +  stdenv,
> +  buildGoModule,
> +  fetchFromGitHub,
> +  xorg,
> +  nix-update-script,
> +}:
> +
> +buildGoModule rec {

```suggestion
buildGoModule (finalAttrs: {
```
a bit more convenient than rec (you can see where attrs come from + can reuse implicit attrs like `finalPackage` (might be needed in some passthrus))
