From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] moar: 1.33.0 -> 2.6.1, rename to moor, modernize
Date: Thu, 04 Sep 2025 12:06:55 +0000
Message-ID: <435670.rc2321854240@nixpkgs.nixlore.dev>
In-Reply-To: <435670.rc2292620459@nixpkgs.nixlore.dev>
References: <435670@nixpkgs.nixlore.dev> <435670.rc2292620459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435670#discussion_r2321854240
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/moor/package.nix b/pkgs/by-name/mo/moor/package.nix
> @@ -0,0 +1,56 @@
> [...]
> +  doInstallCheck = true;
> +
> +  postInstall = ''
> +    installManPage ./moor.1
> +  '';
> +
> +  passthru = {
> +    tests.cross-aarch64 = pkgsCross.aarch64-multiplatform.moor;

I think it's basically harmless in `passthru.tests`. Eventually, it would be nice to make pkgsCross not visible inside packages, but I don't see this as a blocker because we can have some other stage where we add cross tests to packages that need it. Even if we had a way to automatically a cross test build on every package in OfBorg, we'd still need a way to mark which packages were expected to work.
