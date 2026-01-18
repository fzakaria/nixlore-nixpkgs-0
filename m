From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwq: init at 0.0.11
Date: Sun, 18 Jan 2026 15:33:57 +0000
Message-ID: <481315.rc2702508833@nixpkgs.nixlore.dev>
In-Reply-To: <481315.patch.ac802be86ad5@nixpkgs.nixlore.dev>
References: <481315@nixpkgs.nixlore.dev> <481315.patch.ac802be86ad5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481315#discussion_r2702508833
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gw/gwq/package.nix b/pkgs/by-name/gw/gwq/package.nix
> @@ -0,0 +1,57 @@
> [...]
> +      --bash <($out/bin/gwq completion bash) \
> +      --fish <($out/bin/gwq completion fish) \
> +      --zsh <($out/bin/gwq completion zsh)
> +  '';
> +
> +  passthru.tests.version = testers.testVersion {
> +    package = gwq;
> +  };

The test failed in my environment. Does it pass on your machine?

```console
> nix-build --attr pkgs.gwq.passthru.tests
this derivation will be built:
  /nix/store/wqx11a5hkchngrnw4fmrvp8ml984rbhj-gwq-0.0.11-test-version.drv
building '/nix/store/wqx11a5hkchngrnw4fmrvp8ml984rbhj-gwq-0.0.11-test-version.drv'...
Version string '0.0.11' not found!
The output was:
gwq version dev (commit: none, built: unknown)
error: Cannot build '/nix/store/wqx11a5hkchngrnw4fmrvp8ml984rbhj-gwq-0.0.11-test-version.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/sffnzwkvn36mz6ipxzkl2dh5zlmxcy96-gwq-0.0.11-test-version
       Last 3 log lines:
       > Version string '0.0.11' not found!
       > The output was:
       > gwq version dev (commit: none, built: unknown)
       For full logs, run:
         nix log /nix/store/wqx11a5hkchngrnw4fmrvp8ml984rbhj-gwq-0.0.11-test-version.drv
```

I recommend adding `installCheckPhase` for new packages if possible. You can just replace `testVersion` with `versionCheckHook` as one option.

https://github.com/NixOS/nixpkgs/blob/8daa5f27288a0362db473adf651fbd7bef4a5c42/doc/stdenv/passthru.chapter.md?plain=1#L77-L93

https://github.com/NixOS/nixpkgs/blob/bf10851c5ef7ec4371865c5ee565812cbbd43265/doc/hooks/versionCheckHook.section.md?plain=1#L1-L38
