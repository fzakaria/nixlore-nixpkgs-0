From: "jherland" <jherland@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.s3torchconnectorclient: init at 1.5.0
Date: Thu, 17 Sep 2026 15:06:56 +0000
Message-ID: <544094.rc4038393797@nixpkgs.nixlore.dev>
In-Reply-To: <544094.rc4035033009@nixpkgs.nixlore.dev>
References: <544094@nixpkgs.nixlore.dev> <544094.rc4035033009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544094#discussion_r4038393797
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/s3torchconnectorclient/default.nix b/pkgs/development/python-modules/s3torchconnectorclient/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +    setuptools-rust
> +  ];
> +
> +  # Patch metrics-0.24.1 to fix E0521 borrow-checker error under newer rustc.
> +  # Backport of the fix from metrics 0.24.2. See: https://github.com/rust-lang/rust/issues/141402
> +  postPatch = ''
> +    patch -d $cargoDepsCopy/*/metrics-0.24.1 -p1 < ${./fix-metrics-0.24.1-E0521.patch}
> +  '';

Hmm, I don't think so. The patch needs to be applied inside `$cargoDepsCopy/*/metrics-0.24.1` which expands to `/build/cargo-deps-vendor/source-registry-0/metrics-0.24.1` at build time. This path is not relative to the build tree where patches are usually applied (`/build/source/s3torchconnectorclient`), so the patch file would have to somehow try to "escape" the build tree (as well as expand `$cargoDepsCopy/*/metrics-0.24.1`).

I tried to set up an expression using `fetchpatch`, which allows `extraPrefix` to be passed, but I couldn't get it to work.

Throwing Claude on it did not help, either:
> ● No — the patches list won't work here. The standard patches attribute applies patches to the main source tree (equivalent to patch -p1 in $sourceRoot), but this patch targets a vendored Cargo dependency at
  $cargoDepsCopy/*/metrics-0.24.1, which is a completely different directory set up during the cargo setup hook.
>
> The postPatch shell command is the right approach because only a shell snippet can reference $cargoDepsCopy and target the correct subdirectory with -d.
```
