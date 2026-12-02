From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?`symlinkJoin`:_=E2=80=9CNo_such_file_or_directory=E2=80=9D_erro?= =?utf-8?q?r_when_path_contains_spaces?=
Date: Wed, 02 Dec 2026 16:28:23 +0000
Message-ID: <596699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/596699
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

If you give a path that contains spaces to `symlinkJoin`, then the resulting package will fail to build with a “No such file or directory” error.

## Steps to reproduce

1. Create a file named `symlink-join-with-path-that-contains-spaces.nix` that contains the following Nix expression:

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
    }
    ```
1. Attempt to build that Nix expression by running the following command:

    ```bash
    nix-build <path to symlink-join-with-path-that-contains-spaces.nix>
    ```
## Results

When I follow the steps to reproduce on my system, here’s what happens:

<pre><samp>$ nix-build symlink-join-with-path-that-contains-spaces.nix
this derivation will be built:
  /nix/store/va1m9r1bkh7kxbcsnmypx0bgvispxvpl-symlink-join-with-path-that-contains-spaces.drv
building '/nix/store/va1m9r1bkh7kxbcsnmypx0bgvispxvpl-symlink-join-with-path-that-contains-spaces.drv'...
/nix/store/hbkmadgjzsd4jwy54zrfq7kn0aza6rjf-package-with-dir-with-spaces-in-its-name/Directory: No such file or directory
error: Cannot build '/nix/store/va1m9r1bkh7kxbcsnmypx0bgvispxvpl-symlink-join-with-path-that-contains-spaces.drv'.
       Reason: builder failed with exit code 1.
       Output paths:
         /nix/store/7w9w2sbcy0flrhqvvr1nk7lpq9jwggw4-symlink-join-with-path-that-contains-spaces
       Last 1 log lines:
       &gt; /nix/store/hbkmadgjzsd4jwy54zrfq7kn0aza6rjf-package-with-dir-with-spaces-in-its-name/Directory: No such file or directory
       For full logs, run:
         nix-store -l /nix/store/va1m9r1bkh7kxbcsnmypx0bgvispxvpl-symlink-join-with-path-that-contains-spaces.drv
$ </samp></pre>

---
GitHub: https://github.com/NixOS/nixpkgs/issues/596699
