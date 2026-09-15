From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ntpsec: init at 1.2.5
Date: Tue, 15 Sep 2026 20:35:43 +0000
Message-ID: <563253.rc4019969627@nixpkgs.nixlore.dev>
In-Reply-To: <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
References: <563253@nixpkgs.nixlore.dev> <563253.patch.a872dc50200d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563253#discussion_r4019969627
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nt/ntpsec/package.nix b/pkgs/by-name/nt/ntpsec/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +
> +  wafConfigureFlags = [
> +    "--pyshebang=${python3.interpreter}"
> +    "--refclock=${if withRefclocks == null then "all" else withRefclocks}"
> +  ]
> +  ++ lib.optionals withSeccomp [ "--enable-seccomp" ]
> +  ++ lib.optionals (!withDocs) [ "--disable-doc" ];
> +

```suggestion

wafBuildFlags = [ "--notests" ];

```

tests seem to be executed twice (one during build one during check phase below), disable run during build
