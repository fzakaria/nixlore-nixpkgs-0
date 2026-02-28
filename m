From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinder: init at 0.9.3
Date: Sat, 28 Feb 2026 21:23:53 +0000
Message-ID: <464976.rc2867914740@nixpkgs.nixlore.dev>
In-Reply-To: <464976.patch.8435ffb5ff78@nixpkgs.nixlore.dev>
References: <464976@nixpkgs.nixlore.dev> <464976.patch.8435ffb5ff78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464976#discussion_r2867914740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ci/cinder/package.nix b/pkgs/by-name/ci/cinder/package.nix
> @@ -0,0 +1,161 @@
> [...]
> +  ];
> +
> +  prePatch = ''
> +    substituteInPlace proj/cmake/modules/FindMPG123.cmake \
> +      --replace-fail "NO_DEFAULT_PATH" ""
> +
> +    substituteInPlace proj/cmake/modules/FindSNDFILE.cmake \
> +      --replace-fail "NO_DEFAULT_PATH" ""

```suggestion
    substituteInPlace proj/cmake/modules/FindMPG123.cmake proj/cmake/modules/FindSNDFILE.cmake \
      --replace-fail "NO_DEFAULT_PATH" ""
```
