From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.bertopic: init at 0.17.3 + pyqtree, pylabeladjust, datamapplot
Date: Wed, 06 Aug 2025 14:41:19 +0000
Message-ID: <431406.rc2257428033@nixpkgs.nixlore.dev>
In-Reply-To: <431406.patch.4bc179241c60@nixpkgs.nixlore.dev>
References: <431406@nixpkgs.nixlore.dev> <431406.patch.4bc179241c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431406#discussion_r2257428033
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bertopic/default.nix b/pkgs/development/python-modules/bertopic/default.nix
> @@ -0,0 +1,93 @@
> [...]
> +      pillow
> +    ];
> +  };
> +
> +  # In order to make pythonImportsCheck work, NUMBA_CACHE_DIR env var need to
> +  # be set to a writable dir (https://github.com/numba/numba/issues/4032#issuecomment-488102702).
> +  # pythonImportsCheck has no pre* hook, use checkPhase to workaround that.
> +  checkPhase = ''

ignore this, see comment below
```suggestion
  postCheck = ''
```
or `postInstallCheck`, import check is conducted after fixupPhase anyway
