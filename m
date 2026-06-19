From: "unclechu" <unclechu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update patchance 1.1.0 to 1.4.0
Date: Fri, 19 Jun 2026 03:46:19 +0000
Message-ID: <533120.rc3440142274@nixpkgs.nixlore.dev>
In-Reply-To: <533120.rc3439523623@nixpkgs.nixlore.dev>
References: <533120@nixpkgs.nixlore.dev> <533120.rc3439523623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533120#discussion_r3440142274
X-GitHub-Login: unclechu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/jack-client/default.nix b/pkgs/development/python-modules/jack-client/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  LIBJACK2 = "${lib.getLib libjack2}/lib/libjack${stdenv.hostPlatform.extensions.sharedLibrary}";
> +
> +  postPatch = ''
> +    if [[ ! -f "$LIBJACK2" ]]; then
> +      >&2 printf 'libjack is not found by path: %s\n' "''${LIBJACK2@Q}"
> +      exit 1
> +    fi

Hm... Maybe you’re right, it’s not necessary:

```
       > OSError: cannot load library '/nix/store/g04j1g5niwibk6h6l5j407476was6av6-libjack2-1.9.22/lib/libjakc.so': /nix/store/g04j1g5niwibk6h6l5j407476was6av6-libjack2-1.9.22/lib/libjakc.so: cannot open shared object file: No such file or directory
       For full logs, run:
         nix log /nix/store/pi1dbzmabpbpmpirifbbims3mf4p2n5p-python3.13-jack-client-0.5.5.drv
error: Cannot build '/nix/store/qafkm704lb3iwyks0ji1r13zngkl41bn-patchance-1.4.0.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/0bb868fa13ydsaswiqxnpflfcjmrwpc9-patchance-1.4.0
error: Build failed due to failed dependency
```

Because of this check:

```
  pythonImportsCheck = [ "jack" ];
```

It just happens that when importing the `jack` module it immediately tries to load the libjack:

> _lib = _ffi.dlopen(_libname)

I’ll remove the if-check then.
