From: "NyCodeGHG" <NyCodeGHG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clippy: fix cross linting
Date: Sun, 31 Aug 2025 16:58:05 +0000
Message-ID: <434028.rc2312548809@nixpkgs.nixlore.dev>
In-Reply-To: <434028.rc2304816954@nixpkgs.nixlore.dev>
References: <434028@nixpkgs.nixlore.dev> <434028.rc2304816954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434028#discussion_r2312548809
X-GitHub-Login: NyCodeGHG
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

opened a PR to see what upstream thinks: https://github.com/rust-lang/rust-clippy/pull/15597
