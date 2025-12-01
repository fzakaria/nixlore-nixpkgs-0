From: "eveeifyeve" <eveeifyeve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nim: huge refactor of versioning
Date: Mon, 01 Dec 2025 19:05:07 +0000
Message-ID: <461756.rc2578287935@nixpkgs.nixlore.dev>
In-Reply-To: <461756.rc2574877711@nixpkgs.nixlore.dev>
References: <461756@nixpkgs.nixlore.dev> <461756.rc2574877711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461756#discussion_r2578287935
X-GitHub-Login: eveeifyeve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-nim-package.nix b/pkgs/build-support/build-nim-package.nix
> @@ -110,27 +108,31 @@ let
> [...]
> +            { }
>          )
>          // {
>            nimFlags = lockFileNimFlags ++ nimFlags;
>            passthru = passthru // {
> +            depsBuildBuild = [ nim_builder ] ++ depsBuildBuild;
> +            nativeBuildInputs = [ nim ] ++ nativeBuildInputs;
> +

Moved to baseAttrs.
