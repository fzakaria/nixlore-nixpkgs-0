From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Tracking: Package build failures under binfmt_misc qemu-user emulation
Date: Wed, 22 Jul 2026 00:20:20 +0000
Message-ID: <544384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/544384
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stuff fail tests under QEMU linux-user binfmt_misc emulation. We know.

It just happens to work well enough that you might only see these as minor isolated breakages. Unfortunately, being able to use binary caches for aarch64-linux has been hiding the ugliness from most of you.

(No, Nixpkgs official aarch64-linux builds have *never* been running on qemu-user.)

My favorite anecdote about QEMU linux-user emulation being not reliable enough to build a distro on is that at one point not even the *coreutils* tests pass in qemu-user in AT_EXECFD "mode".

See also e.g. the \*sigh\* list: https://github.com/felixonmars/archriscv-packages/blob/master/qemu-user-blacklist.txt (Unfortuate file name from someone who has not yet got the memo, yes I am aware)

What should we do about this? My personal opinions are that I am more inclined to say to *not* add workarounds for building under qemu-user emulation to Nixpkgs, since unfortunately qemu-user is:

- A bad implementation of Linux syscalls (Not a moral judgement. This is just not practical.)
- Difficult to detect properly

I am aware that not fixing this breaks qemu-user use cases but honestly, it is more that qemu-user is breaking qemu-user use cases. I'd say if there's a good way to skip certain tests but *only* under qemu-user, I would accept patches for them (of course, send to upstream first if at all possible), but I'm not aware of ways *cleanly* detect a qemu-user emulated environment.

- #538641
- #501061

(Not sure what labels to put on this. Only tagged riscv64, since it is still somewhat relevant - hopefully not for long.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/544384
