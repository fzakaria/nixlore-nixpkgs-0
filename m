From: "llakala" <llakala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.licenses.helpers: handle string and list licenses correctly
Date: Thu, 15 Oct 2026 11:56:09 +0000
Message-ID: <574361.rc4282638368@nixpkgs.nixlore.dev>
In-Reply-To: <574361.patch.aafc4bd3b487@nixpkgs.nixlore.dev>
References: <574361@nixpkgs.nixlore.dev> <574361.patch.aafc4bd3b487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574361#discussion_r4282638368
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/generic/check-meta.nix b/pkgs/stdenv/generic/check-meta.nix
> @@ -95,20 +95,7 @@ let
> [...]
> -      if isList attrs.meta.license then
> -        any (l: elem l list) attrs.meta.license
> -      else if attrs.meta.license ? "licenseType" then
> -        containsListLicenses attrs.meta.license
> -      else
> -        elem attrs.meta.license list
> -    );
> +    list: attrs: attrs ? meta.license && containsLicenses list attrs.meta.license;

Nit - we should partially apply `containsLicenses list` in a let variable, for the case of a nonempty allowlist / blocklist.
