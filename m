From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.simanneal: migrate to pyproject
Date: Fri, 10 Jul 2026 20:47:13 +0000
Message-ID: <540240.rc3561906748@nixpkgs.nixlore.dev>
In-Reply-To: <540240.patch.c69eb2e658d4@nixpkgs.nixlore.dev>
References: <540240@nixpkgs.nixlore.dev> <540240.patch.c69eb2e658d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540240#discussion_r3561906748
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/simanneal/default.nix b/pkgs/development/python-modules/simanneal/default.nix
> @@ -2,28 +2,35 @@
> [...]
> +    tag = finalAttrs.version;
>      hash = "sha256-yKZHkrf6fM0WsHczIEK5Kxusz5dSBgydK3fLu1nDyvk=";
>    };
>  
> +  build-system = [ setuptools ];
> +
>    nativeCheckInputs = [ pytest ];
>    checkPhase = "pytest tests";

```suggestion
nativeCheckInputs = [ pytestCheckHook ];
```
