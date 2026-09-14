From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plakar: 1.1.5 -> 1.1.6
Date: Mon, 14 Sep 2026 12:06:48 +0000
Message-ID: <562474.rc4004945381@nixpkgs.nixlore.dev>
In-Reply-To: <562474.rc4003343375@nixpkgs.nixlore.dev>
References: <562474@nixpkgs.nixlore.dev> <562474.rc4003343375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562474#discussion_r4004945381
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plakar/package.nix b/pkgs/by-name/pl/plakar/package.nix
> @@ -37,6 +37,11 @@ buildGoModule (finalAttrs: {
>      })
>    ];
>  
> +  # broken test introduce in 1.1.6
> +  postPatch = ''
> +    rm login/completion_code_test.go
> +  '';

Hi,

It's not possible because these tests have been added but not defined in the application.
I assume this was an oversight.

Best Regards

```
# github.com/PlakarKorp/plakar/login [github.com/PlakarKorp/plakar/login.test]
login/completion_code_test.go:52:10: undefined: newTestFlow
login/completion_code_test.go:73:10: undefined: newTestFlow
login/completion_code_test.go:92:10: undefined: newTestFlow
login/completion_code_test.go:117:10: undefined: newTestFlow
FAIL    github.com/PlakarKorp/plakar/login [build failed]
FAIL
```
