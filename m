From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sasview: 5.0.6 -> 6.1.1
Date: Sat, 13 Dec 2025 15:34:27 +0000
Message-ID: <449089.rc2616371953@nixpkgs.nixlore.dev>
In-Reply-To: <449089.patch.124f225546d7@nixpkgs.nixlore.dev>
References: <449089@nixpkgs.nixlore.dev> <449089.patch.124f225546d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449089#discussion_r2616371953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tccbox/default.nix b/pkgs/development/python-modules/tccbox/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    rev = "c46dd0587b70fae9b0be2bf76a2ba13e3f293d3a";
> +    hash = "sha256-cCaDbFDiQmmKY+MhALT5FY7e5929qzyvVJhhnmo6BIY=";
> +  };
> +
> +  postPatch = ''
> +    mkdir tinycc
> +    cp --recursive ${tinycc.out} tinycc/tcc_dist
> +    sed -i '/^[[:space:]]*build_tinycc()[[:space:]]*$/d' setup.py

```suggestion
    cp -r ${tinycc.out} tinycc/tcc_dist
    substituteInPlace setup.py \
      --replace-fail "build_tinycc()" ""
```
