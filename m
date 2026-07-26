From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyperscan: mark static build broken, replace pcre with pcre2; rspamd: pcre -> pcre2; 4.1.0 -> 4.1.2
Date: Sun, 26 Jul 2026 08:39:11 +0000
Message-ID: <544972.rc3652112371@nixpkgs.nixlore.dev>
In-Reply-To: <544972.patch.5992b69d1fff@nixpkgs.nixlore.dev>
References: <544972@nixpkgs.nixlore.dev> <544972.patch.5992b69d1fff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544972#discussion_r3652112371
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyperscan/package.nix b/pkgs/by-name/hy/hyperscan/package.nix
> @@ -111,6 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
>    '';
>  
>    meta = {
> +    broken = stdenv.hostPlatform.isStatic; # A minimum of SSSE3 compiler support is required

```suggestion
    broken = stdenv.hostPlatform.isStatic # A minimum of SSSE3 compiler support is required
      || withStatic;
```

Fwiw, the `substituteInPlace --replace-fail` on the cmake files are busted. Fixing (removing) those, i get `CMake Error at chimera/CMakeLists.txt:31 (add_dependencies): The dependency target "pcre" of target "chimera" does not exist.`

This codepath is used in `python3Packages.hyperscan` (which probably should just be dropped entirely tbh).
