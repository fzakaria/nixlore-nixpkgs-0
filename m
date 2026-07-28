From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltfs: init at 2.4.9.1-10524
Date: Tue, 28 Jul 2026 14:56:11 +0000
Message-ID: <509379.rc3666612131@nixpkgs.nixlore.dev>
In-Reply-To: <509379.patch.517864358cd0@nixpkgs.nixlore.dev>
References: <509379@nixpkgs.nixlore.dev> <509379.patch.517864358cd0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509379#discussion_r3666612131
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260728145611.cLBLjBOmig_D9PKWTn9y8rzAyQ7Vpz8sdPOl4STTk4E@z>

> diff --git a/pkgs/by-name/lt/ltfs/package.nix b/pkgs/by-name/lt/ltfs/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +  buildInputs = [
> +    fuse
> +    icu78
> +    libuuid
> +    libxml2
> +  ];
> +
> +  env.NIX_CFLAGS_COMPILE = "-Wno-declaration-after-statement";

https://github.com/NixOS/nixpkgs/issues/79303

```suggestion
    configureFlags = [
      "CFLAGS=-Wno-declaration-after-statement"
    ];
```

Also, would it be reasonable to add `--enable-fast` to the list? https://github.com/LinearTapeFileSystem/ltfs/blob/7d0de7c0a71296353160f4c5bc082fec9af04e5c/configure.ac#L116-L125
