From: "erooke" <erooke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.roifile: init at v2025.5.10
Date: Tue, 14 Oct 2025 02:08:55 +0000
Message-ID: <435944.rc2427733271@nixpkgs.nixlore.dev>
In-Reply-To: <435944.patch.27881b792e2a@nixpkgs.nixlore.dev>
References: <435944@nixpkgs.nixlore.dev> <435944.patch.27881b792e2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435944#discussion_r2427733271
X-GitHub-Login: erooke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/roifile/default.nix b/pkgs/development/python-modules/roifile/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  build-system = [
> +    setuptools
> +  ];
> +
> +  dependencies = [
> +    numpy
> +  ];
> +


Their [`setup.py`](https://github.com/cgohlke/roifile/blob/master/setup.py) defines the optional dependency group `all`

```py
extras_require={'all': ['matplotlib', 'tifffile']},
```

```suggestion
  dependencies = [
    numpy
  ];

  optional-dependencies = {
    all = [
      matplotlib
      tifffile
    ];
  };
```
