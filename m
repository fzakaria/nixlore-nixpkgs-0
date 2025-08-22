From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] moar: 1.33.0 -> 2.6.1, rename to moor, modernize
Date: Fri, 22 Aug 2025 03:45:29 +0000
Message-ID: <435670.rc2292620459@nixpkgs.nixlore.dev>
In-Reply-To: <435670.patch.ccb8f2abccd2@nixpkgs.nixlore.dev>
References: <435670@nixpkgs.nixlore.dev> <435670.patch.ccb8f2abccd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435670#discussion_r2292620459
X-GitHub-Login: RossSmyth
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

[I have been told not to use pkgsCross within package definitions](https://github.com/NixOS/nixpkgs/pull/430515#issuecomment-3148477761), even within passthru tests.
