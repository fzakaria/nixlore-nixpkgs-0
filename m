From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] python3Packages.deeptutor: init at 1.4.2
Date: Tue, 30 Jun 2026 07:59:59 +0000
Message-ID: <535249.rc3497099969@nixpkgs.nixlore.dev>
In-Reply-To: <535249.patch.1ea8b75b3718@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev> <535249.patch.1ea8b75b3718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249#discussion_r3497099969
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wecom-aibot-sdk/default.nix b/pkgs/development/python-modules/wecom-aibot-sdk/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +    ];
> +    test = [
> +      pytest
> +      pytest-asyncio
> +    ];
> +  };
> +
> +  nativeCheckInputs = [ pytestCheckHook ] ++ optional-dependencies.test;

```suggestion
  nativeCheckInputs = [ pytestCheckHook ] ++ finalAttrs.passthru.optional-dependencies.test;
```
