From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Wed, 27 Aug 2025 17:34:50 +0000
Message-ID: <434028.rc2304816954@nixpkgs.nixlore.dev>
In-Reply-To: <434028.r3161023333@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev> <434028.r3161023333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#discussion_r2304816954
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/patches/clippy-driver-env.patch b/pkgs/development/compilers/rust/patches/clippy-driver-env.patch
> @@ -0,0 +1,24 @@
> [...]
> +@@ -95,6 +95,10 @@ impl ClippyCmd {
> +     }
> + 
> +     fn path() -> PathBuf {
> ++        if let Ok(driver) = env::var("CLIPPY_DRIVER") {
> ++            return PathBuf::from(driver);
> ++        }
> ++

Would be good to know what upstream thinks of this.
