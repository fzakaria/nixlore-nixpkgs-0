From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-fhsenv-bubblewrap: use `hostPlatform.is64bit` for `$out/usr/lib`
Date: Tue, 27 Jan 2026 22:41:49 +0000
Message-ID: <469758.rc2734106932@nixpkgs.nixlore.dev>
In-Reply-To: <469758.rc2702772549@nixpkgs.nixlore.dev>
References: <469758@nixpkgs.nixlore.dev> <469758.rc2702772549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469758#discussion_r2734106932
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

If it helps here is a small one-liner reproducer. Before the change:
```
$ nix-shell --expr 'with import <nixpkgs> { system = "i686-linux"; }; (pkgs.buildFHSEnv { name = "n"; targetPkgs = ps: []; }).env'

$$ ls -l /usr/
total 4
dr-xr-xr-x 1 nobody nogroup 2462 Jan  1  1970 bin
dr-xr-xr-x 1 nobody nogroup   18 Jan  1  1970 include
lrwxrwxrwx 4 nobody nogroup   10 Jan  1  1970 lib -> /usr/lib32
dr-xr-xr-x 1 nobody nogroup 1972 Jan  1  1970 lib32
dr-xr-xr-x 1 nobody nogroup  236 Jan  1  1970 lib64
dr-xr-xr-x 1 nobody nogroup   56 Jan  1  1970 libexec
dr-xr-xr-x 1 nobody nogroup  698 Jan  1  1970 sbin
dr-xr-xr-x 1 nobody nogroup   68 Jan  1  1970 share

$$ ls -l /usr/lib/
total 304
lrwxrwxrwx 2 nobody nogroup   69 Jan  1  1970 Mcrt1.o -> /nix/store/79h9d2mrnab52kq2qj1migna57grjllq-glibc-2.42-47/lib/Mcrt1.o
lrwxrwxrwx 2 nobody nogroup   69 Jan  1  1970 Scrt1.o -> /nix/store/79h9d2mrnab52kq2qj1migna57grjllq-glibc-2.42-47/lib/Scrt1.o
...
```
After the change it generated the loop (now it's all fine as it points to `"lib32"`).

On why `"ln -s /usr/${defaultLib} $out/usr/lib"` is a self-reference:

The way `buildFHSEnv` works is it produces a script to execute. Note how I run `nix-shell` to enter the shell (via `shellHook`). It enters the built chroot of `$out`:
```
$ nix eval --impure --expr 'builtins.trace (with import <nixpkgs> { system = "i686-linux"; }; (pkgs.buildFHSEnv { name = "n"; targetPkgs = ps: []; }).env.shellHook) false'

trace: ignored=(/nix /dev /proc /etc )
ro_mounts=()
symlinks=()
etc_ignored=()



# loop through all entries of root in the fhs environment, except its /etc.
for i in /nix/store/56jbfvwlwdybk3nqajaj45vizbxp2mbh-n-fhsenv-rootfs/*; do
  path="/${i##*/}"
...
```
Note that it enters `/nix/store/56jbfvwlwdybk3nqajaj45vizbxp2mbh-n-fhsenv-rootfs/` as a `chroot` and it becomes a new `/`.
