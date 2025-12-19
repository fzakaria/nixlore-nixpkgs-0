From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gobject-introspection: improve support for structuredAttrs
Date: Fri, 19 Dec 2025 18:09:49 +0000
Message-ID: <471930.rc2635891201@nixpkgs.nixlore.dev>
In-Reply-To: <471930.rc2635817772@nixpkgs.nixlore.dev>
References: <471930@nixpkgs.nixlore.dev> <471930.rc2635817772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471930#discussion_r2635891201
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch b/pkgs/development/libraries/gobject-introspection/absolute_shlib_path.patch

`lib` and `out` are indeed still set and available even if `__structuredAttrs = true;`. However, if I recall correctly from my testing `outputs` is not.

But, if we do have `NIX_GOBJECT_INTROSPECTION_DEFAULT_FALLBACK_LIBPATH` set we will never go into that branch, so I don't see why they would need to be handled explicitly in the setup hook?
