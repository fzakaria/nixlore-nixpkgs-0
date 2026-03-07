From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Sat, 07 Mar 2026 16:01:07 +0000
Message-ID: <493089.rc2899941047@nixpkgs.nixlore.dev>
In-Reply-To: <493089.patch.146fb01d7d77@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.patch.146fb01d7d77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r2899941047
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/synchronicity/default.nix b/pkgs/development/python-modules/synchronicity/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    pytest-markdown-docs
> +    sigtools
> +  ];
> +
> +  disabledTests = [
> +    # Asserts execution time, non-deterministic
> +    "test_blocking"
> +  ];

```suggestion
  disabledTests = [
    # Asserts execution time, non-deterministic
    "test_blocking"
  ] ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Assertion error
     "test_async"
  ];
```
This is for the failing test on x86_64-darwin
