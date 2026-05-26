From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] python3Packages.dbus-fast: 4.0.4 -> 5.0.14, python3Packages.bleak: 2.1.1 -> 3.0.2, python3Packages.bleak-retry-connector: 4.6.0 -> 4.6.1, python3Packages.habluetooth: 6.1.0 -> 6.7.4, python3Packages.aioshelly: 13.25.0 -> 13.26.1
Date: Tue, 26 May 2026 16:31:47 +0000
Message-ID: <524400.rc3305328786@nixpkgs.nixlore.dev>
In-Reply-To: <524400.patch.b661ec7f393f@nixpkgs.nixlore.dev>
References: <524400@nixpkgs.nixlore.dev> <524400.patch.b661ec7f393f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524400#discussion_r3305328786
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bleak/default.nix b/pkgs/development/python-modules/bleak/default.nix
> @@ -1,40 +1,36 @@
> [...]
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-I+nN3/KKF0PC9TO8SULXX1oOGUokYa2tlPVfEJ/0mbY=";
>    };
> 
>    postPatch = ''
> +    substituteInPlace pyproject.toml \
> +      --replace-fail "uv_build>=0.10.9,<0.11.0" "uv_build"
>      substituteInPlace pyproject.toml \

```suggestion
      --replace-fail "uv_build>=0.10.9,<0.11.0" "uv_build" \
```
