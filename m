From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild-ng: fix terminal corruption from background journalctl
Date: Sat, 14 Mar 2026 12:57:07 +0000
Message-ID: <498801.c4060512265@nixpkgs.nixlore.dev>
In-Reply-To: <498801@nixpkgs.nixlore.dev>
References: <498801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498801#issuecomment-4060512265
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Folks, I was trying to think about this issue a little more. IMO in my opinion we are trying to fix the issue in the wrong place, `nixos-rebuild-ng` should only be a script that glues all the necessary things to make a system activation a success, not handle errors from the callers.

IMO, we should revert #463029 and work in `switch-to-activation-ng` instead for it to be resistent to stdout/stderr disconnections, so it doesn't panic if the stdout/stderr suddenly disappear. This way we should avoid those issues in SSH.

At least this is my perspective, what do you think @raboof ?
