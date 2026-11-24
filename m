From: "deviantintegral" <deviantintegral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite: add patches for CVE-2026-119586
Date: Tue, 24 Nov 2026 02:10:10 +0000
Message-ID: <591125.rc4674613395@nixpkgs.nixlore.dev>
In-Reply-To: <591125.rc4669507047@nixpkgs.nixlore.dev>
References: <591125@nixpkgs.nixlore.dev> <591125.rc4669507047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591125#discussion_r4674613395
X-GitHub-Login: deviantintegral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
> @@ -67,6 +67,16 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    # https://sqlite.org/src/info/d684ccc9ec4e41d8
> +    ./CVE-2026-119586-recover-strip-tail.patch
> +    # https://sqlite.org/src/info/f2be7c2a98f2dc65
> +    ./CVE-2026-119586-safe-command.patch
> +    # https://sqlite.org/src/info/d486e997908bbd1b
> +    ./CVE-2026-119586-safe-unregister-fileio.patch
> +    # https://sqlite.org/src/info/8981033053d69c0a
> +    ./CVE-2026-119586-recover-strip-tail-views.patch

It looks like `fetchpatch` needs patchutils, which needs, python, which needs sqlite. So I think we have to do something else to break that loop. Looks like `fetchurl` is a good alternative. I’ll see if pulling in those patches directly still builds.
