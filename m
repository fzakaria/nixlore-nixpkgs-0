From: "okwilkins" <okwilkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] prime-agent: init at 0.9.8
Date: Mon, 10 Aug 2026 19:58:47 +0000
Message-ID: <550774.c5245287970@nixpkgs.nixlore.dev>
In-Reply-To: <550774@nixpkgs.nixlore.dev>
References: <550774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550774#issuecomment-5245287970
X-GitHub-Login: okwilkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Set `UV_PYTHON_DOWNLOADS` to `manual` instead of `never`. The agent's kernel bootstrap [bootstrap.ts](https://github.com/PrimeIntellect-ai/prime-agent/blob/be9e2fa0714e7cd1c6bd9bdb1b554d2cc6550387/packages/coding-agent/src/core/kernel/bootstrap.ts#L733) runs `uv python install 3.11` unconditionally when no kernel venv exists yet and never rejects that with "Python downloads are not allowed".

`manual` still prevents surprise auto-downloads everywhere else but allows the explicit install the bootstrap requires. The kernel venv is then created from the nix system Python (`UV_PYTHON_PREFERENCE=system`), so the managed Python is only a bootstrap prerequisite, not the interpreter the kernel runs on and the download is a no-op ("already installed") on every subsequent run.

I tried many things here but this was the most simple fix. IMO, the redundant 30MB Python download is worth the tradeoff.
```
root@intelligent-turtle-from-tartarus:~# curl -fsSL https://install.determinate.systems/nix | sh -s -- install
info: downloading the Determinate Nix Installer
 INFO nix-installer v3.21.9
Nix install plan (v3.21.9)
Planner: linux (with default settings)

Planned actions:
* Create directory `/nix`
* Install Determinate Nixd
* Extract the bundled Nix (originally from /nix/store/brljxb03y0xglna27mjvvg8lqxhnj5gj-nix-binary-tarball-3.21.9/nix-3.21.9-x86_64-linux.tar.xz) to `/nix/temp-install-dir`
* Create a directory tree in `/nix`
* Synchronize /nix and /nix/var ownership
* Move the downloaded Nix into `/nix`
* Synchronize /nix/store ownership
* Create build users (UID 30001-30032) and group (GID 30000)
* Setup the default Nix profile
* Place the Nix configuration in `/etc/nix/nix.conf`
* Configure the shell profiles
* Configure the Determinate Nix daemon
* Cleanup


Proceed? ([Y]es/[n]o/[e]xplain):
 INFO Step: Create directory `/nix`
 INFO Step: Install Determinate Nixd
 INFO Step: Provision Nix
 INFO Step: Create build users (UID 30001-30032) and group (GID 30000)
 INFO Step: Configure Nix
 INFO Step: Create directory `/etc/tmpfiles.d`
 INFO Step: Configure the Determinate Nix daemon
 INFO Step: Cleanup
 INFO Running self test for shell sh
 INFO Running self test for shell bash
Nix was installed successfully!
To get started using Nix, open a new shell or run `. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh`

root@intelligent-turtle-from-tartarus:~# bash
To run a command as administrator (user "root"), use "sudo <command>".
See "man sudo_root" for details.

root@intelligent-turtle-from-tartarus:~# nix run github:okwilkins/nixpkgs/test-prime-agent#prime-agent

                           ▄▄███▀
     ▄▄▄▄▄              ▄█████▀
     ██████▄         ▄██████▀
    ▄███▀███▄     ▄███▀▄██▀          version  v0.7.0
    ███ ▄████▄▄▄████▀▄▄██            model    deepseek-v4-flash
   ▀██  ▀█████████▀▀▀▀▀▀             cwd      ~
   ▄██   ██████▀▀ ▄███
  █████    ▀█▄▄▄█████▀
 ███████▄  ████████▀
 ▀███▀▀    █████▀


 Model: deepseek-v4-flash


  Run a random python command


 The user wants me to run a random python command. Let me pick something simple and harmless, like a random math computation or a fun snippet. Let me run something like printing a random number, or maybe computing something interesting like the first
 few Fibonacci numbers, or a random quote.

 Let me just do something fun and simple in IPython.

 ✓ python · roll = random.randint(1, 6) · ↑ 8 ↓ 4 lines · 5ms · Ctrl+O to collapse

 › import random

   # Random python command: roll a die and compute a fun fact
   roll = random.randint(1, 6)
   nums = [random.randint(1, 100) for _ in range(5)]
   print(f"🎲 You rolled a {roll}!")
   print(f"Random numbers: {nums}")
   print(f"Sum: {sum(nums)} | Product: {__import__('math').prod(nums)}")
   print(f"Factorial of {roll}: {__import__('math').factorial(roll)}")

   🎲 You rolled a 2!
   Random numbers: [52, 74, 67, 26, 91]
   Sum: 310 | Product: 609992656
   Factorial of 2: 2

 Done. Simple fun output. Let me summarize.

 Done! Here's what the random command produced:

 - 🎲 Dice roll: 2
 - Random numbers: [52, 74, 67, 26, 91]
 - Sum: 310
 - Product: 609,992,656
 - Factorial of the roll (2!): 2
```
