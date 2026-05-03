From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] stdenv/check-meta: various performance cleanups
Date: Sun, 03 May 2026 12:05:07 +0000
Message-ID: <514492.rc3178082315@nixpkgs.nixlore.dev>
In-Reply-To: <514492.patch.4da12f050a21@nixpkgs.nixlore.dev>
References: <514492@nixpkgs.nixlore.dev> <514492.patch.4da12f050a21@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514492#discussion_r3178082315
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -81,13 +81,17 @@ let
> [...]
> +    attrs:
>      attrs ? meta.license
>      && (
>        if isList attrs.meta.license then
>          any (l: elem l list) attrs.meta.license
>        else if attrs.meta.license ? "licenseType" then
> -        lib.licenses.containsLicenses list attrs.meta.license
> +        containsListLicenses attrs.meta.license

Why does this help?
