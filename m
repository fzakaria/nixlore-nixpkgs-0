From: "epompeii" <epompeii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bencher, bencher-console: init at 0.5.8
Date: Thu, 30 Oct 2025 02:00:52 +0000
Message-ID: <456672.rc2476182695@nixpkgs.nixlore.dev>
In-Reply-To: <456672.rc2472352408@nixpkgs.nixlore.dev>
References: <456672@nixpkgs.nixlore.dev> <456672.rc2472352408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456672#discussion_r2476182695
X-GitHub-Login: epompeii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bencher/package.nix b/pkgs/by-name/be/bencher/package.nix
> @@ -0,0 +1,69 @@
> [...]
> +      "bencher_api"
> +      "bencher_cli"
> +    ];
> +  };
> +
> +  # does dlopen() libfontconfig during tests and at runtime
> +  RUSTFLAGS = lib.optionalString stdenv.targetPlatform.isElf "-C link-arg=-Wl,--add-needed,${fontconfig.lib}/lib/libfontconfig.so";
> +

If you set the `--no-default-features` flag, then no Bencher Plus (`plus`) code will be included and the resulting binary will only be built from code that is MIT/Apache 2.0 dual licensed.

It should be possible to build the API server with `--no-default-features`. I test this in CI, and it's a requirement for each release. Definitely want to figure out what the issue is here.
