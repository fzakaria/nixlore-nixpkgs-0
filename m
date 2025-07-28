From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.wirelesstagpy: init at 0.8.1
Date: Mon, 28 Jul 2025 22:37:33 +0000
Message-ID: <428769.rc2237977894@nixpkgs.nixlore.dev>
In-Reply-To: <428769.patch.aa1953e8fa18@nixpkgs.nixlore.dev>
References: <428769@nixpkgs.nixlore.dev> <428769.patch.aa1953e8fa18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428769#discussion_r2237977894
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wirelesstagpy/default.nix b/pkgs/development/python-modules/wirelesstagpy/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    requests-mock
> +  ];
> +
> +  pytestFlagsArray = [
> +    "test/"
> +    # Requires tl.testing dependency
> +    "--ignore=test/test_cloud_push.py"
> +  ];

```suggestion
  enabledTests = [ "test/" ];
  
  disabledTestPaths = [
    # Requires tl.testing dependency
    "test/test_cloud_push.py"
  ];
```
