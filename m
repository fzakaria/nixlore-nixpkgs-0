From: "JamieMagee" <JamieMagee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] minimal-bootstrap: Cross-compile to any *-linux platform
Date: Wed, 04 Mar 2026 03:26:11 +0000
Message-ID: <494106.rc2881591918@nixpkgs.nixlore.dev>
In-Reply-To: <494106@nixpkgs.nixlore.dev>
References: <494106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494106#discussion_r2881591918
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/el/elfutils/package.nix b/pkgs/by-name/el/elfutils/package.nix
> @@ -57,6 +57,11 @@ stdenv.mkDerivation (finalAttrs: {
>        url = "https://git.alpinelinux.org/aports/plain/main/elfutils/musl-strndupa.patch?id=2e3d4976eeffb4704cf83e2cc3306293b7c7b2e9";
>        sha256 = "sha256-7daehJj1t0wPtQzTv+/Rpuqqs5Ng/EYnZzrcf2o/Lb0=";
>      })
> +    (fetchpatch {
> +      name = "fix-aarch64_attributes.patch";
> +      url = "https://inbox.sourceware.org/elfutils-devel/20260224213226.3212482-1-mark@klomp.org/raw";

Looks like this was merged in:
- https://sourceware.org/git/?p=elfutils.git;a=commit;h=b27adc5262e807f341ca0a4910ce04294144f79a
- https://sourceware.org/pipermail/elfutils-devel/2026q1/009008.html
