From: "themadbit" <themadbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.prometrix: 0.1.18-unstable-2024-04-30 -> 0.2.9-unstable-2026-03-01; krr: 1.7.1 -> 1.28.0
Date: Tue, 19 May 2026 10:22:52 +0000
Message-ID: <498992.rc3265532535@nixpkgs.nixlore.dev>
In-Reply-To: <498992.rc3040436713@nixpkgs.nixlore.dev>
References: <498992@nixpkgs.nixlore.dev> <498992.rc3040436713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498992#discussion_r3265532535
X-GitHub-Login: themadbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/kr/krr/package.nix b/pkgs/by-name/kr/krr/package.nix
> @@ -1,52 +1,64 @@
> [...]
>    ];
>  
>    nativeCheckInputs = with python3.pkgs; [
> +    pytest-asyncio
>      pytestCheckHook
>    ];
>  
> +  # https://github.com/robusta-dev/krr/issues/435

The test's failure is not a nixpkgs dependency issue. The upstream tests use a deprecated argument `mix_stderr`.
Disabled the check with a comment on the upstream tracking issue to support the latest dependencies.
