From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Sun, 31 Aug 2025 20:11:16 +0000
Message-ID: <434028.rc2312611631@nixpkgs.nixlore.dev>
In-Reply-To: <434028.patch.5c92e9254c5a@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev> <434028.patch.5c92e9254c5a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#discussion_r2312611631
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/default.nix b/pkgs/development/compilers/rust/default.nix
> @@ -127,12 +127,17 @@ in
> [...]
> +          in
> +          if !fastCross then
> +            clippy-unwrapped
> +          else
> +            self.callPackage ./clippy-wrapper.nix {
> +              inherit clippy-unwrapped;
> +              sysroot = self.rustc-unwrapped;
> +            };

Let's always have a clippy-unwrapped attribute, like we do for rustc?
