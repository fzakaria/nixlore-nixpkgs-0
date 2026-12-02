From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] emerge: 2.8.9 -> 3.0.8
Date: Wed, 02 Dec 2026 14:26:53 +0000
Message-ID: <589464.rc4771075027@nixpkgs.nixlore.dev>
In-Reply-To: <589464.patch.982f46debdb8@nixpkgs.nixlore.dev>
References: <589464@nixpkgs.nixlore.dev> <589464.patch.982f46debdb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589464#discussion_r4771075027
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/emerge/default.nix b/pkgs/development/python-modules/emerge/default.nix
> @@ -133,29 +129,40 @@ buildPythonPackage (finalAttrs: {
> [...]
> +    inherit cudaSupport;
>  
> -    tests = callPackage ./tests { };
> +    tests = (callPackage ./tests { }) // {
> +      full = callPackage ./tests/full.nix {
> +        emerge = finalAttrs.finalPackage;
> +      };
> +    };

Why not just define `full` in `pkgs/development/python-modules/emerge/tests/default.nix` ?

```nix
let
# ...
in
{
  full = callPackage ./full.nix { };
}
// testAttrs
```

PS: emerge is already passed through in the test, so we don't need to pass the final package.
