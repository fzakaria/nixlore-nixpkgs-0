From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: `pkgsi686Linux.bmake`
Date: Mon, 25 Aug 2025 01:12:45 +0000
Message-ID: <430002.c3218541887@nixpkgs.nixlore.dev>
In-Reply-To: <430002@nixpkgs.nixlore.dev>
References: <430002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/430002#issuecomment-3218541887
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’ve developed a workaround for this bug, and I think that I know why this bug is happening.

## Workaround

1. Make sure that the following are true about your system:

    - The Nix Daemon’s user must be root. I don’t know how to figure out which user is the Nix Daemon’s user, but I do know that [the Nix Reference Manual says that the Nix Daemon’s user is typically root](https://nix.dev/manual/nix/2.28/advanced-topics/distributed-builds#testing).

    - The SSH config file for root should be stored at `/etc/ssh/ssh_config`. If root has an SSH config at `~root/.ssh/ssh_config`, then the script that I wrote for this workaround might work, but I’m not sure. If root has no SSH config whatsoever, then the script that I wrote will probably work, but I’m not sure.

    - The [`run0`](https://www.freedesktop.org/software/systemd/man/latest/run0.html) command is available and works for your user account.

    -  Your user account must be a [trusted user](https://nix.dev/manual/nix/2.28/command-ref/conf-file#conf-trusted-users).

1. _(Recommended)_ Back up `/etc/ssh/ssh_config` and `~root/.ssh/ssh_config` (if they exist). The script that I wrote for this workaround is supposed to backup and restore those files automatically for you, but there’s a chance that the script has bugs. It’s better to be safe than sorry.

1. Make sure that your root user account has an SSH key that doesn’t require an ssh passphrase. The key must be stored in `~root/.ssh`.

1. Create a file named `i686-linux-bmake.nix` that contains this Nix expression:

    ```nix
    # This file is dedicated to the public domain using 🅭🄍1.0:
    # <https://creativecommons.org/publicdomain/zero/1.0>.
    let
      nixpkgsCommit = "eb87960a203e0c5d845745cfe904a712dc231a46";
      nixpkgsTarball = builtins.fetchTarball {
        url = "https://github.com/NixOS/nixpkgs/archive/${nixpkgsCommit}.tar.gz";
        sha256 = "10qzb0hzj38qyl7mqj9azpsh4ahlysqzdzqz7czx8p84gkcjrmsg";
      };
      pkgs = import nixpkgsTarball { };
    in
    pkgs.pkgsi686Linux.bmake
    ```
1. Open two terminals.

1. In the first terminal, prepare your system for using a remote builder and start a single-threaded virtual machine that can be used as a remote builder by running this command:

    ```bash
    nix --extra-experimental-features 'nix-command flakes' run git+https://codeberg.org/JasonYundt/jasons-minimal-nixos-configs.git?rev=02d28cfb20ef6cd3214a84499166ec7edfb21e1e#run-remote-builder
    ```
1. Enter your password (potentially many times) if prompted.

1. Wait for the virtual machine that you started in the first terminal to finish starting. You’ll know that it’s finished starting when you see a root command prompt that looks like this:

    ```console
    [root@test-vm-ext4:~]#
    ```
1. In the second terminal, start adding the virtual machine to root’s SSH `known_hosts` file by running this command:

    ```bash
    run0 -- ssh ssh://nix-builder@localhost echo 'Connected successfully!'
    ```
1. If that command asks you for a password, then enter your password. If that command asks you “Are you sure you want to continue connecting (yes/no/[fingerprint])?”, then answer “yes”.

1. In the second terminal, try to use the virtual machine as a remote builder to build `i686-linux-bmake.nix` by running this command

    ```bash
    nix-build <path to i686-linux-bmake.nix> --builders 'ssh://nix-builder@localhost i686-linux'
    ```
1. If the previous command fails, then keep running it over and over again until the build succeeds. It looks like some tests (other than `varname-dot-make-jobs`, the test that this bug report is about) are flakey. Those other tests seem to fail only sometimes.

1. After the build has finished, go back to the first terminal and shut down the virtual machine by running this command:

    ```bash
    systemctl poweroff
    ```
1. Respond to any password prompts if they appear.

## Why does the problem happen?

This problem is related to bmake’s `-j` flag. Here’s what bmake’s man page says about that flag:

<blockquote><pre>       -j max_jobs
               Specify  the  maximum  number of jobs that bmake may have
               running at any one time.  If max_jobs is a floating point
               number, or ends with ‘C’, then the value is multiplied by
               the number of CPUs reported online  by  sysconf(3).   The
               value of max_jobs is saved in .MAKE.JOBS.  […]</blockquote></pre>

The problem is caused because one of bmake’s tests fails. The test is meant to test what happens when `max_jobs` ends with a “C”. Here’s the chunk of code that fails (it’s located in `<path to bmake’s source code>/unit-tests/varname-dot-make-jobs.mk`):
```Makefile
# If -j arg is floating point or ends in C;
# .MAKE.JOBS is a multiple of _SC_NPROCESSORS_ONLN
# No news is good news here.
jCvals ?= 1 1.2 2

jC:
	@for j in ${jCvals}; do \
	e=`echo "${NCPU} * $$j" | bc | sed 's/\.[0-9]*//'`; \
	g=`${MAKE} -r -f /dev/null -V .MAKE.JOBS -j$${j}C`; \
	test $$g = $$e || echo "$$g != $$e"; \
	done

.endif
```
Let’s say that run that chunk of code on a system that has 5 threads. At some point, the above for loop will end up running these two commands:
```bash
echo "5 * 1.2" | bc | sed 's/\.[0-9]*//
make -r -f /dev/null -V .MAKE.JOBS -j1.2C
```
The first command ends up calculating 5 * 1.2 using [`bc`](https://en.wikipedia.org/wiki/Bc_(programming_language)). The second command ends up calculating 5 * 1.2 using bmake. Here’s a quote from [GNU bc](https://www.gnu.org/software/bc)’s man page:

<blockquote><pre>   NUMBERS
       The  most  basic element in bc is the number.  Numbers are arbi‐
       trary precision numbers.  This precision is both in the  integer
       part  and  the fractional part.  All numbers are represented in‐
       ternally in decimal and all  computation  is  done  in  decimal.</pre></blockquote>

Here’s what I think is happening: the previously included quote from bmake’s man page said that the number 1.2 would be interpreted as a floating point number. The previously included quote from bc’s man page says that 1.2 would be interpreted as an arbitrary precision decimal number. My guess is that bmake uses more precise floating-point numbers on `x86_64-linux` and less precise floating-point numbers on `i686-linux`. On `i686-linux`, the lack of precision causes bmake to calculate that 5 * 1.2 = 5. `bc` uses arbitrary precision decimal numbers instead of floating point numbers so it ends up correctly calculating that 5 * 1.2 = 6 regardless of the system type.

I’m going to try to contribute a patch to NetBSD so that (hopefully) this can get fixed upstream.
