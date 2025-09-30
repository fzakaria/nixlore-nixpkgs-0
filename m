From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.soqt: 2020-12-05-unstable -> 1.6.4; migrate to qt6 and pkgs/by-name
Date: Tue, 30 Sep 2025 06:51:08 +0000
Message-ID: <447375.rc2390048112@nixpkgs.nixlore.dev>
In-Reply-To: <447375.patch.b4999b227442@nixpkgs.nixlore.dev>
References: <447375@nixpkgs.nixlore.dev> <447375.patch.b4999b227442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447375#discussion_r2390048112
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pivy/default.nix b/pkgs/development/python-modules/pivy/default.nix
> @@ -1,74 +1,61 @@
> [...]
> +
> +    nativeBuildInputs = [
> +      swig
> +      cmake
> +      python
> +      pythonRecompileBytecodeHook
> +    ]
> +    ++ lib.optionals (stdenv.buildPlatform == stdenv.hostPlatform) [

This is unnecessarily strict.

```suggestion
    ++ lib.optionals (stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
```
`stdenv.buildPlatform == stdenv.hostPlatform` will be false e.g. for `i686` from `x86_64`, but it *can* execute (and thus perform the import check).

But: You probably don't need this check at all. `doCheck` / `doInstallCheck` get forced to false if `canExecute` fails, meaning the hook won't run anyways. You can probably just add it unconditionally and cross will still work.
