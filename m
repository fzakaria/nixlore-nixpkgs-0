From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Tue, 15 Sep 2026 20:40:25 +0000
Message-ID: <563253.rc4020007238@nixpkgs.nixlore.dev>
In-Reply-To: <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev> <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4020007238
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +    "--refclock=${if withRefclocks == null then "all" else withRefclocks}"
> +  ]
> +  ++ lib.optionals withSeccomp [ "--enable-seccomp" ]
> +  ++ lib.optionals (!withDocs) [ "--disable-doc" ];
> +
> +  wafInstallFlags = [ "--destdir=/" ];
> +
> +  enableParallelBuilding = true;

```suggestion
```

not needed as set by waf setup hook: https://github.com/NixOS/nixpkgs/blob/c405b5fceebf127192b02790f35546fd01d9baa8/pkgs/by-name/wa/waf/setup-hook.sh#L27
