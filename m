From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_`symlinkJoin`:_=E2=80=9CNo_such_file_or_directory=E2=80=9D_?= =?utf-8?q?error_when_path_contains_spaces?=
Date: Wed, 02 Dec 2026 21:01:21 +0000
Message-ID: <596699.c7358675303@nixpkgs.nixlore.dev>
In-Reply-To: <596699@nixpkgs.nixlore.dev>
References: <596699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596699#issuecomment-7358675303
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> To fix add `__structuredAttrs = true;` to your symlinkJoin invocation.

That’s a surprising thing to read. Before I had filed this issue, I had tried enabling structured attributes in order to see if doing so would fix the problem, and it did not seem to work. I just tried following the steps to reproduce from the [OP](https://github.com/NixOS/nixpkgs/issues/596699#issue-6749662267) again, but this time I used the following Nix expression instead of the one in the OP:
```nix
# This file is dedicated to the public domain using 🅭🄍1.0:
# <https://creativecommons.org/publicdomain/zero/1.0>.
let
  # This is the tip of nixos-unstable at the moment.
  nixpkgsCommit = "c555305170f8bdcc9d420912c04cdf3d6d61d08c";
  nixpkgsDirectory = builtins.fetchTarball {
    url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
    sha256 = "0ansxaygwmb5mbqp52ljnzpb82sg54jl8z5vvjfa9ba62l50yqrz";
  };
  pkgs = import nixpkgsDirectory { };
  package-with-dir-with-spaces-in-its-name =
    pkgs.runCommand "package-with-dir-with-spaces-in-its-name" { }
      ''
        mkdir --parents -- "$out/Directory with spaces in its name"
        echo Hello, world! > "$out/Directory with spaces in its name/File.txt"
      '';
in
pkgs.symlinkJoin {
  name = "symlink-join-with-path-that-contains-spaces";
  paths = [ "${package-with-dir-with-spaces-in-its-name}/Directory with spaces in its name" ];
  __structuredAttrs = true;
}
```
Here’s what happens when I follow the steps to reproduce using that Nix expression:

<pre><samp>$ nix-build symlink-join-with-path-that-contains-spaces.nix
this derivation will be built:
  /nix/store/h4kpdrjbs8bq7yibyqbm6xffhd743cpp-symlink-join-with-path-that-contains-spaces.drv
building '/nix/store/h4kpdrjbs8bq7yibyqbm6xffhd743cpp-symlink-join-with-path-that-contains-spaces.drv'...
usage: /nix/store/4mjxclya8kjy49817nzffhk1cg4mcc2y-lndir-1.0.6/bin/lndir [-silent] [-ignorelinks] [-withrevinfo] fromdir [todir]
error: Cannot build '/nix/store/h4kpdrjbs8bq7yibyqbm6xffhd743cpp-symlink-join-with-path-that-contains-spaces.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/r1hnj1z04avbgrzz2ypp9167g162fqpb-symlink-join-with-path-that-contains-spaces
       Last 1 log lines:
       &gt; usage: /nix/store/4mjxclya8kjy49817nzffhk1cg4mcc2y-lndir-1.0.6/bin/lndir [-silent] [-ignorelinks] [-withrevinfo] fromdir [todir]
       For full logs, run:
         nix-store -l /nix/store/h4kpdrjbs8bq7yibyqbm6xffhd743cpp-symlink-join-with-path-that-contains-spaces.drv
$ </samp></pre>

Could you please share the exact code that you used in order to determine that adding `__structuredAttrs = true;` would fix this issue? It looks like I’m doing something wrong, but I can’t figure out what.
