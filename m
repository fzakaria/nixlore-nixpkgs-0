From: "different-error" <different-error@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nordvpn: add meshnet support
Date: Mon, 19 Oct 2026 13:05:42 +0000
Message-ID: <564752.rc4314152988@nixpkgs.nixlore.dev>
In-Reply-To: <564752.patch.977e797f5c75@nixpkgs.nixlore.dev>
References: <564752@nixpkgs.nixlore.dev> <564752.patch.977e797f5c75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564752#discussion_r4314152988
X-GitHub-Login: different-error
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtelio/package.nix b/pkgs/by-name/li/libtelio/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    "--skip=device::tests::test_enable_all_direct_features"
> +  ];
> +
> +  doCheck = true;
> +
> +  # save shared object before cargo test relinks it with a test only variant
> +  postBuild = ''
> +    install -Dm755 "$(find target -name libtelio.so -path '*/release/*' | head -1)" "$TMPDIR/libtelio.so"

This looks like a code smell. Rust packages don't normally install .so files in their postBuild
