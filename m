From: "bashfulrobot" <bashfulrobot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] insomnia: 12.2.0 -> 12.6.0
Date: Mon, 25 May 2026 19:15:12 +0000
Message-ID: <524112.c4536620444@nixpkgs.nixlore.dev>
In-Reply-To: <524112@nixpkgs.nixlore.dev>
References: <524112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524112#issuecomment-4536620444
X-GitHub-Login: bashfulrobot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Heads up before this gets merged: I filed [Kong/insomnia#9951](https://github.com/Kong/insomnia/issues/9951) against 12.6.0 earlier today. On Linux, launching the AppImage from a `.desktop` entry (or anything where stdout is not a live TTY) crashes the main process with `Uncaught Exception: Error: write EPIPE` before the window opens. 12.5.0 works fine through the same `appimageTools.wrapType2` wrapper, so this is a 12.6.0 regression upstream.

Most nixpkgs users hit Insomnia via the desktop entry, so this would land as a broken Linux build for them. I think it is worth holding the merge until upstream patches it, or at least until someone else can confirm the repro. Happy to either rebase on a future point release once it lands, or close this PR if a fix takes a while.
