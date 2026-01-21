From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rosbags: add missing safelz4 dependency on python >=3.14
Date: Wed, 21 Jan 2026 16:25:25 +0000
Message-ID: <477020.rc2713347195@nixpkgs.nixlore.dev>
In-Reply-To: <477020.patch.1223c633f449@nixpkgs.nixlore.dev>
References: <477020@nixpkgs.nixlore.dev> <477020.patch.1223c633f449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477020#discussion_r2713347195
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/rosbags/default.nix b/pkgs/development/python-modules/rosbags/default.nix
> @@ -44,7 +46,8 @@ buildPythonPackage rec {
>      ruamel-yaml
>      typing-extensions
>      zstandard
> -  ];
> +  ]
> +  ++ lib.optional (!pythonOlder "3.14") safelz4;

```suggestion
  ++ lib.optional (pythonAtLeast "3.14") safelz4;
```
