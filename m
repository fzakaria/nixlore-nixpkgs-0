From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] codediff: init at 0.28.1
Date: Sun, 22 Nov 2026 09:47:13 +0000
Message-ID: <590580.rc4657582089@nixpkgs.nixlore.dev>
In-Reply-To: <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
References: <590580@nixpkgs.nixlore.dev> <590580.patch.70fed8e03a22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590580#discussion_r4657582089
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/codediff/package.nix b/pkgs/by-name/co/codediff/package.nix
> @@ -0,0 +1,76 @@
> [...]
> +
> +  cargoTestFlags = [
> +    # Exclude the dev-only xtask crate from the test run.
> +    # --exclude is a cargo flag (requires --workspace), so it must go here,
> +    # not in checkFlags (those are passed to the test binary after `--`).
> +    "--workspace"
> +    "--exclude=xtask"
> +  ];

```suggestion
  ]
  ++ lib.optionals stdenv.hostPlatform.isDarwin [
    # The watcher tests fail with "unable to start FSEvent stream",
    # as FSEvents is not available in the darwin sandbox
    "--exclude=watcher"
  ];
```
to fix the darwin failure.
