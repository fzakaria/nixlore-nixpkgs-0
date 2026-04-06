From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyads: fix build failure; 3.5.1 -> 3.5.2
Date: Mon, 06 Apr 2026 02:46:31 +0000
Message-ID: <501815.rc3037740820@nixpkgs.nixlore.dev>
In-Reply-To: <501815.patch.f7c53d4d6d82@nixpkgs.nixlore.dev>
References: <501815@nixpkgs.nixlore.dev> <501815.patch.f7c53d4d6d82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501815#discussion_r3037740820
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyads/default.nix b/pkgs/development/python-modules/pyads/default.nix
> @@ -9,27 +10,39 @@
> [...]
> +        'return sys.platform.startswith("linux") or sys.platform.startswith("darwin")' \
> +        'return False'
> +
> +    # Load adslib from nix store instead of searching sys.path
> +    substituteInPlace src/pyads/pyads_ex.py \
> +      --replace-fail \
> +        'ctypes.CDLL(adslib_path)' \
> +        'ctypes.CDLL("${adslib}/lib/adslib.so")'

```suggestion
        'ctypes.CDLL("${lib.getLib adslib}/lib/adslib.so")'
```
