From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: use `hostPlatform.is64bit` for `$out/usr/lib`
Date: Sun, 18 Jan 2026 22:23:07 +0000
Message-ID: <469758.rc2702772549@nixpkgs.nixlore.dev>
In-Reply-To: <469758.patch.6972fda528b1@nixpkgs.nixlore.dev>
References: <469758@nixpkgs.nixlore.dev> <469758.patch.6972fda528b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469758#discussion_r2702772549
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
> @@ -46,14 +46,8 @@ let
> [...]
> -    {
> -      "i686-linux" = "lib32";
> -      "x86_64-linux" = "lib64";
> -      "aarch64-linux" = "lib64";
> -    }
> -    .${stdenv.system} or (throw "Please expand list of system with defaultLib for '${stdenv.system}'");
> +  # What should $out/usr/lib be linked to: lib or lib64?
> +  defaultLib = if stdenv.hostPlatform.is64bit then "lib64" else "lib";

Below it create a link to itself:

```
        ln -s /usr/${defaultLib} $out/usr/lib
```

As a result `i686-linux` creates invalid environments:

```
$ ls /usr/lib/
ls: cannot access '/usr/lib/': Too many levels of symbolic links
```
