From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python314Packages.python-lsp-black
Date: Tue, 21 Jul 2026 16:58:33 +0000
Message-ID: <543713.rc3624089394@nixpkgs.nixlore.dev>
In-Reply-To: <543713.rc3613343030@nixpkgs.nixlore.dev>
References: <543713@nixpkgs.nixlore.dev> <543713.rc3613343030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543713#discussion_r3624089394
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-lsp-black/default.nix b/pkgs/development/python-modules/python-lsp-black/default.nix
> @@ -41,6 +42,11 @@ buildPythonPackage rec {
>      ++ lib.optional (lib.versionAtLeast black.version "24.3.0") (fetchpatch {
>        url = "https://github.com/python-lsp/python-lsp-black/commit/9298585a9d14d25920c33b188d79e820dc98d4a9.patch";
>        hash = "sha256-4u0VIS7eidVEiKRW2wc8lJVkJwhzJD/M+uuqmTtiZ7E=";
> +    })
> +    # https://github.com/python-lsp/python-lsp-black/pull/65 (black >= 26.5)
> +    ++ lib.optional (lib.versionAtLeast black.version "26.5.0") (fetchpatch {

Hey @SuperSandro2000 

I think this PR should ship without modification as it accomplishes its intended goal which is to get the build working again. While I agree that your suggestion is likely the correct action, it is scope creep and does not have buy-in from @cpcloud who is the only maintainer of this package. Can we move forward?
