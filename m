From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: signal-desktop: crash on startup when using gpu
Date: Fri, 07 Nov 2025 15:43:55 +0000
Message-ID: <459481.c3503280235@nixpkgs.nixlore.dev>
In-Reply-To: <459481@nixpkgs.nixlore.dev>
References: <459481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459481#issuecomment-3503280235
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot reproduce this issue.

One thing that recently changed is that signal uses electron 38 which respects `XDG_SESSION_TYPE`. If it was working for you in earlier versions then it's possible that you were running it through xwayland. Check if `XDG_SESSION_TYPE=x11 signal-desktop` works for you.

The error logs you have posted don't seem to have anything signal specific. Could you check if just running plain electron manages to create a window? Ensure that you use the 38 version, e.g., `nix run nixpkgs#electron_38`.

As a side note you seem to be using slightly older nixpkgs commit since at `nixos-unstable` the signal-desktop is at version 7.71.1, though I doubt updating will fix your issue.
