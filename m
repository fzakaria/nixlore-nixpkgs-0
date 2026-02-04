From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototypejs: set pname and version
Date: Wed, 04 Feb 2026 10:33:51 +0000
Message-ID: <486756.rc2763317213@nixpkgs.nixlore.dev>
In-Reply-To: <486756.patch.d0ce61aafd3a@nixpkgs.nixlore.dev>
References: <486756@nixpkgs.nixlore.dev> <486756.patch.d0ce61aafd3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486756#discussion_r2763317213
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/prototypejs/package.nix b/pkgs/by-name/pr/prototypejs/package.nix
> @@ -1,10 +1,9 @@
>  { lib, fetchurl, ... }:
> -let
> +fetchurl (finalAttrs: {
> +  pname = "prototype-${finalAttrs.version}.js";

pname should not contain version number.
```suggestion
  pname = "prototype";
  name = "${finalAttrs.pname}-${finalAttrs.version}.js";
```
