From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-prctl: fix build on aarch64 by disabling test
Date: Tue, 17 Nov 2026 22:18:27 +0000
Message-ID: <588214.rc4606548292@nixpkgs.nixlore.dev>
In-Reply-To: <588214.patch.4fd0abd3dcc9@nixpkgs.nixlore.dev>
References: <588214@nixpkgs.nixlore.dev> <588214.patch.4fd0abd3dcc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588214#discussion_r4606548292
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-prctl/default.nix b/pkgs/development/python-modules/python-prctl/default.nix
> @@ -44,7 +45,10 @@ buildPythonPackage rec {
>      # This will fail if prctl(PR_SET_SPECULATION_CTRL, PR_SPEC_FORCE_DISABLE)
>      # has been set system-wide, even outside the sandbox
>      "test_speculation_ctrl"
> -  ];
> +  ]
> +  # get_tsc doesn't actually raise OSError
> +  # The test has an "untested" comment, presumably it's just incorrect
> +  ++ lib.optional stdenv.isAarch64 "test_tsc";

```suggestion
  ++ lib.optional stdenv.hostPlatform.isAarch64 "test_tsc";
```
This is the more explicit option
