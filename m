From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cppman: init at 0.5.9
Date: Sun, 27 Jul 2025 02:22:28 +0000
Message-ID: <426830.rc2233598739@nixpkgs.nixlore.dev>
In-Reply-To: <426830.patch.6b78cd27f2ec@nixpkgs.nixlore.dev>
References: <426830@nixpkgs.nixlore.dev> <426830.patch.6b78cd27f2ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426830#discussion_r2233598739
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cp/cppman/package.nix b/pkgs/by-name/cp/cppman/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +    groff
> +  ];
> +
> +  # cppman pins all dependency versions via requirements.txt as install_requires
> +  pythonRelaxDeps = true;
> +
> +  # bs4 is merely a dummy package and can be safely removed
> +  patchPhase = ''

```suggestion
  postPatch = ''
```

Overriding `patchPhase` will invalidate `patches` in subsequent overrides
