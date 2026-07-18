From: "coolcuber" <coolcuber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] latexml-oxide: init at 0.7.6
Date: Sat, 18 Jul 2026 21:01:07 +0000
Message-ID: <543239.rc3609186618@nixpkgs.nixlore.dev>
In-Reply-To: <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
References: <543239@nixpkgs.nixlore.dev> <543239.patch.c0aa3eaf3959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543239#discussion_r3609186618
X-GitHub-Login: coolcuber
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

```suggestion
  postBuild = lib.optionalString (stdenv.hostPlatform == stdenv.buildPlatform) ''
```
I think this is the reasonable way to handle the cross-compilation issue.  This way, the dumps will still be generated and used if they can be, but cross-compliation isn't broken.
