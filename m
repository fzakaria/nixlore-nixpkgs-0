From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {s2n-tls,aws-c-cal}: build against aws-lc
Date: Wed, 09 Dec 2026 19:39:37 +0000
Message-ID: <599961.rc4862503544@nixpkgs.nixlore.dev>
In-Reply-To: <599961.patch.3356ce65b594@nixpkgs.nixlore.dev>
References: <599961@nixpkgs.nixlore.dev> <599961.patch.3356ce65b594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599961#discussion_r4862503544
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209193937.fiOF2TAOVhPHnfO-9ST2V-I_NHb8bUrn6k2y26ncMI0@z>

> diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
> @@ -30,11 +30,14 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +  buildInputs = [ aws-lc ];
>  
> -  propagatedBuildInputs = [ openssl ]; # s2n-config has find_dependency(LibCrypto).
> +  propagatedBuildInputs = [ aws-lc ]; # s2n-config has find_dependency(crypto).
>  
> -  cmakeFlags = [ (lib.cmakeBool "BUILD_SHARED_LIBS" true) ];
> +  cmakeFlags = [
> +    (lib.cmakeBool "BUILD_SHARED_LIBS" true)

More of a nit than anything. Feel free to ignore if it you want.
```suggestion
    (lib.cmakeBool "BUILD_SHARED_LIBS" stdenv.hostPlatform.hasSharedLibraries)
```
