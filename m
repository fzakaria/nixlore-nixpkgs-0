From: "MrSmoer" <MrSmoer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libdebug: init at 0.9.0
Date: Mon, 05 Jan 2026 17:10:37 +0000
Message-ID: <469398.rc2662215523@nixpkgs.nixlore.dev>
In-Reply-To: <469398.rc2662057130@nixpkgs.nixlore.dev>
References: <469398@nixpkgs.nixlore.dev> <469398.rc2662057130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469398#discussion_r2662215523
X-GitHub-Login: MrSmoer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libdebug/default.nix b/pkgs/development/python-modules/libdebug/default.nix

Unrelated to the issues i ran into before - outside of the nix-build environment - it tries to debug a few executeables as part of the tests and seems to be unable to open `/proc/1129/maps`, failing with `No such file or directory`.
I am not sure why this fails; whether it is because of sandboxing (probably) and whether one would like to give those privileges to build-process anyways.
I am honestly not sure on how to continue with that from this point, what do you think? @Sigmanificient 

The tests will also fail in general when the builder has `/proc/sys/kernel/yama/ptrace_scope` set to `2 - admin-only attach` or `3 - no attach`
