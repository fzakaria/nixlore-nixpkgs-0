From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.otter-grader: init at 6.1.6; python3Packages.fica: init at 0.4.1
Date: Wed, 29 Apr 2026 21:17:58 +0000
Message-ID: <512278.rc3164226311@nixpkgs.nixlore.dev>
In-Reply-To: <512278.patch.dde7586eb40c@nixpkgs.nixlore.dev>
References: <512278@nixpkgs.nixlore.dev> <512278.patch.dde7586eb40c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512278#discussion_r3164226311
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fica/default.nix b/pkgs/development/python-modules/fica/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    pyyaml
> +    sphinx
> +  ];
> +
> +  pythonImportsCheck = [
> +    "fica"
> +  ];
> +

It'd be nice to also run `pytestCheckHook`.

Looking at https://github.com/chrispyles/fica/blob/v0.4.1/pyproject.toml#L32-L35 you'll probably need:
```nix
nativeCheckInputs = [
  pytestCheckHook
  numpy
]
```

Double check if numpy is actually used by the pytest suite. Avoid running `coverage` tests, which are more of an upstream concern. You may need to disable flaky or impure tests, e.g. tests with network access. See https://nixos.org/manual/nixpkgs/unstable/#using-pytestcheckhook
