From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Datalad next unbreak
Date: Sun, 29 Nov 2026 18:50:54 +0000
Message-ID: <592601.rc4732688597@nixpkgs.nixlore.dev>
In-Reply-To: <592601.patch.3edb1362b992@nixpkgs.nixlore.dev>
References: <592601@nixpkgs.nixlore.dev> <592601.patch.3edb1362b992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592601#discussion_r4732688597
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datalad-core/default.nix b/pkgs/development/python-modules/datalad-core/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    "test_call_git_oneline"
> +  ];
> +
> +  nativeCheckInputs = [
> +    datasalad
> +    pytestCheckHook
> +    git-annex
> +  ];

```suggestion
  ]
  ++ finalAttrs.passthru.optional-dependencies.annex;
```

We always include optional dependencies in the check inputs
