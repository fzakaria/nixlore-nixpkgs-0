From: "aaronjheng" <aaronjheng@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mysql-shell: 8.4.6 -> 8.4.8, mysql-shell-innovation: 9.4.0 -> 9.6.0
Date: Tue, 02 Dec 2025 04:03:31 +0000
Message-ID: <465893.rc2579505585@nixpkgs.nixlore.dev>
In-Reply-To: <465893.patch.bdd88971af8a@nixpkgs.nixlore.dev>
References: <465893@nixpkgs.nixlore.dev> <465893.patch.bdd88971af8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465893#discussion_r2579505585
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/mysql-shell/innovation.nix b/pkgs/development/tools/mysql-shell/innovation.nix
> @@ -69,6 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
>    ];
>  
>    postPatch = ''
> +    # Without this patch, the build will fail if boost is installed via Homebrew on macOS.

I believe it's mysql-server. There are some checks in mysql-server's CMake files. Nothing that Nix can do about it.
