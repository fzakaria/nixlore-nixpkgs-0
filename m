From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixpkgs-manual:_`passthru.shell`=E2=80=99s_`redirects`_comm?= =?utf-8?q?and_fails_if_path_to_`doc/shell.nix`_contains_spaces?=
Date: Thu, 27 Nov 2025 22:03:11 +0000
Message-ID: <465609.c3587381585@nixpkgs.nixlore.dev>
In-Reply-To: <465609@nixpkgs.nixlore.dev>
References: <465609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465609#issuecomment-3587381585
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll take a look at this in a bit, but meanwhile, why is the reproducer as big if, as you said, the issue can occur simply if the path to my local clone has spaces in it?

The steps to reproduce are so long because I was trying to do the following:

- Automate the process. That way there’s less room for human error. It also allows me to be more confident when testing potential fixes for this problem.

- Reproduce the bug in a mostly pure manner. This makes it very unlikely that the bug would reproduce on my machine but not reproduce on someone else’s machine.

- Make sure that there are no extra files or directories left over after reproducing the bug (other than extra Nix store paths that can be garbage collected).

> If I just move my local clone to a path with spaces, can I not reproduce?

On my machine, I can reproduce this bug by storing my local clone in a path that contains spaces and then running `cd <nixpkgs directory>/doc && nix-shell --run 'redirects --help'`. I don’t know whether or not doing that same thing on your system will reproduce this bug for you or not.
