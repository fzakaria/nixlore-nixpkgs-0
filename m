From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Thu, 30 Jul 2026 01:22:12 +0000
Message-ID: <509379.rc3679208390@nixpkgs.nixlore.dev>
In-Reply-To: <509379.rc3666597881@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.rc3666597881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3679208390
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260730012212.Gcs8u23A0uJ4RsgYjj3zCFpcalZvJTHb0Ma9n3xKqAs@z>

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-declaration-after-statement";
> +
> +  meta = {
> +    description = "Reference implementation of the open-source tape filesystem standard ltfs";
> +    homepage = "https://github.com/LinearTapeFileSystem/ltfs";
> +    license = lib.licenses.bsd3;
> +    platforms = lib.platforms.linux;

I'm not sure how well nixpkgs supports freebsd these days (I don't think we support netbsd at all), but the `platforms` meta field in general is supposed to tell what platforms the software itself claims/seems to support. The `broken` field is our way to say "this software works on this platform in theory, but our package is currently out of order for this platform".
