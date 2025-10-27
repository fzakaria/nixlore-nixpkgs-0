From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fetch{url,zip,git}: restructure with `lib.extendMkDerivation`
Date: Mon, 27 Oct 2025 17:21:11 +0000
Message-ID: <455994.c3452470613@nixpkgs.nixlore.dev>
In-Reply-To: <455994@nixpkgs.nixlore.dev>
References: <455994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455994#issuecomment-3452470613
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There are some extra rebuilding packages after the name-attribute changes. i'll take a look.

The current implementation of `fetchurl` precedes `pname`+`version` higher than its `name` attribute, and derived fetchers passes their default `name` through `name` without shadowing the `pname`+`version` attributes.

Should we keep the original logic, or add another `defaultName` attribute to hold the default names?

Update:

I choose to observe the original logic with some modification to make `pname` and `version` overridable.

`fetchurl` now always set `stdenvNoCC.mkDerivation`'s `name` attributes, but consider the following value respectively:
1. "${finalAttrs.pname}-${finalAttrs.version}" when both `finalAttrs.pname` and `finalAttrs` are available and non-null.
2. "url" when `showUrl` is true. AFAIK, this is mainly for `pkgs.resolveMirrorUrls` or for debugging.
3. `name` when `name` is non-null. This is where derived build helpers can insert their own default `name`.
4. `baseNameOf (toString (lib.head urls_))` otherwise.
