From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.flynt: 1.0.1 -> 1.0.6
Date: Wed, 14 Jan 2026 13:37:50 +0000
Message-ID: <480035.rc2690462050@nixpkgs.nixlore.dev>
In-Reply-To: <480035.patch.e9369cf79af3@nixpkgs.nixlore.dev>
References: <480035@nixpkgs.nixlore.dev> <480035.patch.e9369cf79af3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480035#discussion_r2690462050
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flynt/default.nix b/pkgs/development/python-modules/flynt/default.nix
> @@ -7,23 +7,28 @@
> [...]
>    build-system = [ hatchling ];
>  
> -  propagatedBuildInputs = [ astor ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
> +  propagatedBuildInputs = [
> +    astor
> +    hatch-vcs
> +  ]
> +  ++ lib.optionals (pythonOlder "3.11") [ tomli ];

`hatch-vcs` is not a runtime dependency. It should go into `build-system`. 

```suggestion
```

`tomli` is not longer needed (`master` doesn't have Python 3.11 anymore). `astor` was removed with https://github.com/ikamensh/flynt/pull/219.
