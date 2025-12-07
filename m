From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udev-hid-bpf: init at 2.2.0-20251121
Date: Sun, 07 Dec 2025 07:08:45 +0000
Message-ID: <466876.rc2596121525@nixpkgs.nixlore.dev>
In-Reply-To: <466876.patch.2ac7ffe8667e@nixpkgs.nixlore.dev>
References: <466876@nixpkgs.nixlore.dev> <466876.patch.2ac7ffe8667e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466876#discussion_r2596121525
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ud/udev-hid-bpf/package.nix b/pkgs/by-name/ud/udev-hid-bpf/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +    zlib
> +  ];
> +
> +  nativeCheckInputs = with python3Packages; [
> +    click
> +    gitpython
> +    pytest
> +  ];

Need a `doCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;` to actually run tests.

I get a test failure in `test_sync_with_kernel_tree.py`, but it seems to be a problem with a test script itself, not the code under test. And in any case we don't use `sync_with_kernel_tree.py` so it should be safe to skip.
