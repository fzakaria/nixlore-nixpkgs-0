From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.smpclient: 6.0.0 -> 7.0.1
Date: Fri, 22 May 2026 21:14:31 +0000
Message-ID: <520696.rc3291242045@nixpkgs.nixlore.dev>
In-Reply-To: <520696.rc3290208744@nixpkgs.nixlore.dev>
References: <520696@nixpkgs.nixlore.dev> <520696.rc3290208744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520696#discussion_r3291242045
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/smpclient/default.nix b/pkgs/development/python-modules/smpclient/default.nix
> @@ -15,38 +15,42 @@
> [...]
> +  };
> +
>    nativeCheckInputs = [
>      pytest-asyncio
>      pytestCheckHook
> -  ];
> +  ]
> +  ++ lib.concatAttrValues optional-dependencies;

Applied in 281cf61 — `nativeCheckInputs` now uses `++ optional-dependencies.all`. Thanks!
