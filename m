From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sage: disable ntl threading on darwin
Date: Tue, 14 Jul 2026 05:35:48 +0000
Message-ID: <541155.rc3576281599@nixpkgs.nixlore.dev>
In-Reply-To: <541155.rc3568203870@nixpkgs.nixlore.dev>
References: <541155@nixpkgs.nixlore.dev> <541155.rc3568203870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541155#discussion_r3576281599
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sage/sage-env.nix b/pkgs/by-name/sa/sage/sage-env.nix
> @@ -179,12 +181,17 @@ writeTextFile rec {
> [...]
> +        [
> +          stdenv.cc.libc
> +          singular
> +          giac
> +          gap
> +        ]
> +        ++ lib.optionals isDarwinAarch64 [
> +          maxima.lisp-compiler

Oh, it could be that `ecl` is partially broken on Darwin:

```
$ nix-build -A ecl
/nix/store/q8pz5drwf87ywpp31w1i50khss7dh9k9-ecl-26.5.5
$ otool -L result/lib/libecl.dylib
result/lib/libecl.dylib:
	@rpath/libecl.26.5.dylib (compatibility version 26.5.5, current version 0.0.0)
	/nix/store/laz33q7r0h804hars6yn8yfcvlmg2a61-gmp-with-cxx-6.3.0/lib/libgmp.10.dylib (compatibility version 16.0.0, current version 16.0.0)
	/nix/store/y2rhq0l14jwy4s2bixj2z7v6ccs3wpm5-libffi-40/lib/libffi.7.dylib (compatibility version 9.0.0, current version 9.0.0)
	/usr/lib/libSystem.B.dylib (compatibility version 1.0.0, current version 1345.100.2)
```

Could you try adding `fixDarwinDylibNames` to `ecl`'s `nativeBuildInputs`, to see if the `@rpath` in the first line of the otool output disappears? If it does disappear, could you submit a separate PR, given that this change affects a much larger number of packages?
