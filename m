From: "marienz" <marienz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: backport loaddefs-gen fixes
Date: Sat, 07 Nov 2026 12:05:52 +0000
Message-ID: <583977.c6706717799@nixpkgs.nixlore.dev>
In-Reply-To: <583977@nixpkgs.nixlore.dev>
References: <583977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583977#issuecomment-6706717799
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> please rebase it onto nixpkgs-unstable

Ugh, missed that bit in CONTRIBUTING (which I swear I read, but I don't re-read it on each PR and apparently can't keep all of it in my head).

>  It is interesting to read your debugging process

Hah: I have a habit of using bug trackers as note-keeping applications, any semblance of a "process" is accidental :) 

> Note that typst-ts-mode has worked around this issue by manually expanding the define-compilation-mode macro

Well spotted... (I searched their bug tracker but stopped after I'd found the open issue I mentioned, should've kept looking through closed issues / PRs)

> I slightly prefer not backporting these fixes in Nixpkgs

I see where you're coming from, especially since upstream considered the change too risky to backport: unfortunately packages like typst-ts-mode will then probably have to work around this anyway to work with non-nixpkgs Emacs 31. (And so far I'm not aware of another package being broken by this.)

(As far as I can tell this did work in older Emacs, see [my comment here](https://codeberg.org/meow_king/typst-ts-mode/issues/103#issuecomment-27372426), so it's all a bit unfortunate)

I'll close this PR (but may revisit hacking around this in melpa2nix if I stumble across another broken package... that did seem to work, but it's ugly enough I don't want to go down that path if it's no longer necessary.)
