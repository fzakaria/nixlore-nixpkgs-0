From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] odin: Fix arm64-apple-darwin builds
Date: Tue, 29 Jul 2025 15:34:33 +0000
Message-ID: <429353.rc2240236991@nixpkgs.nixlore.dev>
In-Reply-To: <429353.patch.ec50b11d4f54@nixpkgs.nixlore.dev>
References: <429353@nixpkgs.nixlore.dev> <429353.patch.ec50b11d4f54@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429353#discussion_r2240236991
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/od/odin/package.nix b/pkgs/by-name/od/odin/package.nix
> @@ -29,11 +29,22 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> +    lib.optionalString (stdenv.hostPlatform.system == "aarch64-darwin") ''
> +      # Odin is still using 'arm64-apple-macos' as the target name for this architecture and
> +      # it results in a warning whenever the Odin compiler is ran on "arm64-apple-darwin".
> +      # This replacement changes the target in the Odin compiler to remove the nix warning.
> +
> +      cd src
> +      sed -i -e 's/str_lit("arm64-apple-macosx")/str_lit("arm64-apple-darwin")/g' build_settings.cpp
> +      cd ..

Actually no
1. Instead of `cd ... cd`, `pushd` and `popd` are traditionally used:
```sh
pushd src
  # do stuff inside src
popd # now you're back where you started
```
2. But it's excessive anyway: you could've just edited `src/build_settings.cpp` directly. Why overthink?
3. And for such non-regex replacements in Nixpkgs it's more idiomatic to use `substituteInPlace` (or `substitute`, if you want to also move/rename the file) (already builtin in Stdenv):
```suggestion
      substituteInPlace src/build_settings.cpp \
        --replace-fail "arm64-apple-macosx" "arm64-apple-darwin"
```
