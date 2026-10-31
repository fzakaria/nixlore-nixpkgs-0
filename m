From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/installer-tools: nixos-version forces GTK icon cache rebuild on unrelated commits
Date: Sat, 31 Oct 2026 00:36:01 +0000
Message-ID: <581144.c6536594325@nixpkgs.nixlore.dev>
In-Reply-To: <581144@nixpkgs.nixlore.dev>
References: <581144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/581144#issuecomment-6536594325
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh, while trying to implement this: I now got that this idea seems rather non-trivial: nixos-version is currently expected to be executed from outside a given system derivation & should still reflect the version is was built for. Which is not necessarily the version on which the system is currently running. And we cannot rely on relative paths either as nixos-version is not required to be called from its `sw/bin/nixos-version` symlink.

Of course when nixos-rebuild is adapted to read the JSON by itself, then this works. As long as the `nixos-rebuild` and the interesting system derivation (with either `nixos-version.json` and/or `nixos-version` command) being in sync. A naive implementation would rather introduce a break in `nixos-rebuild` being able to work with a mismatching `nixos-version` build & vice versa. Do you have any idea to work around that?
