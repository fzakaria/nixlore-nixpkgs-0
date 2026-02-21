From: "slice" <slice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: beeper: journalctl spam
Date: Sat, 21 Feb 2026 05:16:52 +0000
Message-ID: <486164.c3938194308@nixpkgs.nixlore.dev>
In-Reply-To: <486164@nixpkgs.nixlore.dev>
References: <486164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/486164#issuecomment-3938194308
X-GitHub-Login: slice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be an easiest to stop logging to stdout, as opposed to doing something more fine-grained? […] stdout logs (journal) are effectively redundant.

@zh4ngx the log files are indeed used by the team to debug, and they're critical for conducting autopsies on the root cause behind user-reported issues; that being said, i don't believe they make stdout output entirely redundant, as it's useful to have diagnostic output come down a live pipe instead of being forced to frantically `tail -f` the right log file right after you spawn the executable (and the log files are rotated, too, which would make that a bit more annoying)

in other words, i think live log output to stdout is ok[^1] in the sense that the AppImage cannot simply assume that it is redundant (i.e. going to the journal) 100% of the time, unless there's some weird AppImage logging behavior i don't know about

so, i think the Nix derivation wrapping the binary and silencing output is coherent in the sense that NixOS is at the level where it "knows more" about how the log output will be handled and it's therefore in the position to override it crudely. hopefully that isn't too much yapping. ^^

[^1]: probably not at the current volume, and there should be log level settings via env/config file at some point; i simply took a look at the app code as-is to help y'all come to a patch quickly
