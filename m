From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Tue, 28 Jul 2026 14:54:29 +0000
Message-ID: <509379.rc3666597881@nixpkgs.nixlore.dev>
In-Reply-To: <509379.patch.517864358cd0@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.patch.517864358cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3666597881
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260728145429.fDIVIolwkU0nm1VHVnfY_NpyZgNpCXIihursEkrqDq4@z>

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

Upstream advertises multiple other platforms, but I assume it doesn't work on macos in its current form. I don't have a mac to test it though so the `broken` line is just a guess.

```suggestion
    platforms = with lib.platforms; linux ++ darwin ++ freebsd ++ netbsd;
    broken = stdenv.hostPlatform.isDarwin;
```
