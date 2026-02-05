From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prototypejs: set pname and version
Date: Thu, 05 Feb 2026 21:12:10 +0000
Message-ID: <486756.rc2771182297@nixpkgs.nixlore.dev>
In-Reply-To: <486756.rc2763317213@nixpkgs.nixlore.dev>
References: <486756@nixpkgs.nixlore.dev> <486756.rc2763317213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486756#discussion_r2771182297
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

Still need the name line as this requires the `.js` ending

```
name = "${finalAttrs.pname}-${finalAttrs.version}.js";
```
