From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Backport_to_Stable:_carapace_1.3.3_=E2=86=92_1.4.1?=
Date: Fri, 15 Aug 2025 11:34:43 +0000
Message-ID: <431446.c3191311891@nixpkgs.nixlore.dev>
In-Reply-To: <431446@nixpkgs.nixlore.dev>
References: <431446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431446#issuecomment-3191311891
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I just doubled checked to make sure that when running this test nixpkgs-25.05 was up to date, and it totally was, CONFIRMING that nushell is BROKEN in current nixpkgs-25.05, contrary to @marienz 

The message in that output ("This flag has been renamed to `--optional (-o)` to better reflect its behavior" from `get`) was [introduced in 0.106.0](https://github.com/nushell/nushell/commit/beb3ec6a495e4156cc3169bb8bdad0846f59d49a), and although [nixpkgs-unstable has 0.106.1](https://github.com/NixOS/nixpkgs/blob/15fd31a8adf72f953f3daf380122b32aee7e75dd/pkgs/shells/nushell/default.nix#L26), release-25.05 is [still on 0.104.0](https://github.com/NixOS/nixpkgs/blob/5a8ffe7405453abb8c3cd36c38a2e9f06cf65c70/pkgs/shells/nushell/default.nix#L23-L26). So I'm not sure how you're triggering that message, but I'm reasonably sure it somehow involves a nushell that isn't the one from stable.

Since `nu -v` prints 0.104.0: if you run just `nu` (launching a nested/inner nushell) I'd expect that to not print the same error message. If it does, something really strange is going on...

(I actually did something like this to myself earlier: I normally launch nushell by having `programs.tmux.shell = getExe config.programs.nushell.package`, but that puts a full store path to nushell in tmux.conf... and that file's not reloaded on nixos-rebuild / home-manager switch, so new tmux panes would still print the same error message you're getting, but then running "nu" inside them worked fine. I needed an extra step (restart tmux or update its default-shell setting) after changing the version of nushell I'd configured there. Any chance you've done something similar?)
