From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_ejabberd:_26.02_=E2=86=92_26.04?=
Date: Fri, 03 Apr 2026 16:54:15 +0000
Message-ID: <504293.rc3033574927@nixpkgs.nixlore.dev>
In-Reply-To: <504293.rc3033067567@nixpkgs.nixlore.dev>
References: <504293@nixpkgs.nixlore.dev> <504293.rc3033067567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504293#discussion_r3033574927
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ej/ejabberd/package.nix b/pkgs/by-name/ej/ejabberd/package.nix
> @@ -166,13 +176,41 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +            applyPatches {
> +              inherit (finalAttrs) src patches;
> +              name = "${finalAttrs.pname}-${finalAttrs.version}-patched";
> +            };
> +        hash = "sha256-MTyoc8ozrCi3W0CXmxyLpyU8v+vlUjcbLnv/1ev/Qqo=";
> +      })
> +    else
> +      null;

I would assume these flags + dropping jQuery are going to be merged for the next release since someone else opened the merge request… which to me would mean adding support for jQuery for 1 patch isn’t super useful.

`pkgs.exatorrent.override { withUI = false; }` takes this same approach (but doesn’t handle if patches are applied). The `applyPatches` could potentially be dropped once merged under the assumption folks generally won’t be needing to patch the `package.json` or `package-lock.json`.

What we get is the ability to not think about the version the are shipping, changing the update script.
