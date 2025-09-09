From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dash: add missing test dependency psutil
Date: Tue, 09 Sep 2025 18:13:36 +0000
Message-ID: <441543.rc2334401522@nixpkgs.nixlore.dev>
In-Reply-To: <441543.patch.34d880e0dd3f@nixpkgs.nixlore.dev>
References: <441543@nixpkgs.nixlore.dev> <441543.patch.34d880e0dd3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441543#discussion_r2334401522
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash/default.nix b/pkgs/development/python-modules/dash/default.nix
> @@ -111,6 +111,7 @@ buildPythonPackage rec {
>      pytest-mock
>      mock
>      pyyaml
> +    psutil
>    ];

Or maybe...

```suggestion
  ] ++ lib.flatten (builtins.attrValues optional-dependencies);
```
