From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.modal: init at 1.3.5
Date: Fri, 27 Mar 2026 23:49:13 +0000
Message-ID: <493089.rc3003700408@nixpkgs.nixlore.dev>
In-Reply-To: <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
References: <493089@nixpkgs.nixlore.dev> <493089.patch.81de696839d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493089#discussion_r3003700408
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/modal/default.nix b/pkgs/development/python-modules/modal/default.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +    # Fails due to "Jupyter is migrating its paths to use standard platformdirs"
> +    "test/notebook_test.py"
> +  ];
> +  disabledTests = [
> +    # Non-deterministic
> +    "test_queue_blocking_put"
> +  ];

```suggestion
  ];
  
  __darwinAllowLocalNetworking = true;
```
Let's try that. One test fails on darwin.
