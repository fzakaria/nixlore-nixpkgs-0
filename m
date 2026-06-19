From: "debtquity" <debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stalwart: 0.15.5 -> 0.16.10
Date: Fri, 19 Jun 2026 15:10:20 +0000
Message-ID: <531887.rc3443298920@nixpkgs.nixlore.dev>
In-Reply-To: <531887.rc3440868840@nixpkgs.nixlore.dev>
References: <531887@nixpkgs.nixlore.dev> <531887.rc3440868840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531887#discussion_r3443298920
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stalwart_0_16/package.nix b/pkgs/by-name/st/stalwart_0_16/package.nix
> @@ -0,0 +1,300 @@
> [...]
> +  nativeCheckInputs = [
> +    openssl
> +    # ... panicked at crates/utils/src/lib.rs:94:17: Failed to build TLS connectors: Failed to build platform verifier: unexpected error: No CA certificates were loaded from the system
> +    cacert
> +  ];
> +
> +  # Allow network access during tests on Darwin/macOS
> +  __darwinAllowLocalNetworking = true;

It’s needed when tests executed in check phase bind to local ports on darwin systems.

it’s a shortcut to punch a hole in macOS sandbox builds (sandbox builds on macOS are not the same as Linux systems)
