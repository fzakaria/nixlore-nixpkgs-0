From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Sat, 18 Jul 2026 22:46:22 +0000
Message-ID: <543239.rc3609336719@nixpkgs.nixlore.dev>
In-Reply-To: <543239.rc3609186618@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.rc3609186618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3609336719
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/la/latexml-oxide/package.nix b/pkgs/by-name/la/latexml-oxide/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +  env.RUSTC_BOOTSTRAP = 1;
> +
> +  checkFlags = [
> +    # fails because the tests/ folder is missing from the crate tarball
> +    "--skip=util::test::exemption_audit::exemption_keys_have_unique_stems"
> +  ];
> +
> +  postBuild = ''

I have done something similar using `buildPlatform.canExecute`, and copying the files from `buildPackages.latexml-oxide` if we can't compile the file. It's fragile against overrides, but that's not surprising, as far as I know you can't really do this better.
