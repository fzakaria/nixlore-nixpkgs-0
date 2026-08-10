From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skggm: init at 0.2.8-unstable-2025-06-14
Date: Mon, 10 Aug 2026 21:47:33 +0000
Message-ID: <543845.rc3753642721@nixpkgs.nixlore.dev>
In-Reply-To: <543845.patch.366542b7fa7c@nixpkgs.nixlore.dev>
References: <543845@nixpkgs.nixlore.dev> <543845.patch.366542b7fa7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543845#discussion_r3753642721
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/skggm/default.nix b/pkgs/development/python-modules/skggm/default.nix
> @@ -0,0 +1,125 @@
> [...]
> +  # temporary merged tree. Some upstream tests are incompatible with current
> +  # scikit-learn and are skipped.
> +  nativeCheckInputs = [
> +    pytestCheckHook
> +  ];
> +
> +  preCheck = ''
> +    sitePackages=$(echo "$out"/lib/python*/site-packages)

```suggestion
    sitePackages=$(echo "$out"/${python.sitePackages})
```
