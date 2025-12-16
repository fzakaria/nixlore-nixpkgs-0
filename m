From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcan: init at 0.5.0
Date: Tue, 16 Dec 2025 13:27:27 +0000
Message-ID: <471049.rc2623287796@nixpkgs.nixlore.dev>
In-Reply-To: <471049.patch.8f5e971eb2f3@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev> <471049.patch.8f5e971eb2f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049#discussion_r2623287796
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/fastcan/default.nix b/pkgs/development/python-modules/fastcan/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +    writableTmpDirAsHomeHook
> +  ];
> +
> +  pytestFlagsArray = [
> +    "-o cache_dir=$HOME/"
> +  ];

```suggestion
  preCheck = ''
    rm -rf fastcan
  '';

  nativeCheckInputs = [
    pytestCheckHook
  ];
```
Thanks for taking the time to investigate. This is a very common trap that we often face in nixpkgs.
Usually we do like this.
