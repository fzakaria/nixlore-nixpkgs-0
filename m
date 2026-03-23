From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.py-nymta: init at 0.4.0
Date: Mon, 23 Mar 2026 03:27:57 +0000
Message-ID: <502360.rc2972655415@nixpkgs.nixlore.dev>
In-Reply-To: <502360.patch.20a079ba13bb@nixpkgs.nixlore.dev>
References: <502360@nixpkgs.nixlore.dev> <502360.patch.20a079ba13bb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502360#discussion_r2972655415
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/py-nymta/default.nix b/pkgs/development/python-modules/py-nymta/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    pytest-asyncio
> +  ];
> +
> +  preCheck = ''
> +    export HOME=$(mktemp -d)
> +  '';

```suggestion
  nativeCheckInputs = [
    pytestCheckHook
    pytest-asyncio
    writableTmpDirAsHomeHook
  ];
```
