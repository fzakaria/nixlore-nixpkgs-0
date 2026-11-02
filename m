From: "tophcodes" <tophcodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] herdr-core, herdr-desktop: init
Date: Mon, 02 Nov 2026 11:29:16 +0000
Message-ID: <581031.rc4441831833@nixpkgs.nixlore.dev>
In-Reply-To: <581031.rc4438379068@nixpkgs.nixlore.dev>
References: <581031@nixpkgs.nixlore.dev> <581031.rc4438379068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581031#discussion_r4441831833
X-GitHub-Login: tophcodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/he/herdr-core/package.nix b/pkgs/by-name/he/herdr-core/package.nix
> @@ -0,0 +1,210 @@
> [...]
> +
> +  nativeCheckInputs = [
> +    git
> +    python3
> +  ];
> +
> +  # Upstream CI also skips the timing-bound tests on macOS.
> +  doCheck = !stdenv.hostPlatform.isDarwin;

I ran them on my Intel Mac against nixos-26.05 with `sandbox = true`, without `tests/stitch.rs` and with two test threads, as upstream CI does. 12 of 294 tests failed.

Eight fail because the sandbox blocks TCP on localhost, notifyd and the login shell, or because its build directory makes a socket path too long for macOS. The other four failed on timing, which may be down to my slow machine. The comment above `doCheck` wrongly put this on upstream CI, it now names the sandbox.

@iamppborah, if you can run them on aarch64-darwin, I'd add `__darwinAllowLocalNetworking` and skip what still fails there. Otherwise I'd leave them off for this PR.
