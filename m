From: "g-branden-robinson" <g-branden-robinson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] groff: Add patch addressing performance regression
Date: Sun, 10 May 2026 19:58:05 +0000
Message-ID: <514498.c4416205516@nixpkgs.nixlore.dev>
In-Reply-To: <514498@nixpkgs.nixlore.dev>
References: <514498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514498#issuecomment-4416205516
X-GitHub-Login: g-branden-robinson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hi @g-branden-robinson. One of the first things I tried when I found this issue and confirmed that it comes from `groff` is trying to render with `-rcR=0` like suggested in https://savannah.gnu.org/bugs/?68326, however the issue is that this changes the semantics of the rendered document. If I remember correctly I couldn't fully search text inside the document anymore with `less` (because now it is not rendered as a single page anymore), rendering the manpage useless.

Wow, that's a surprise to me.

Ah, I think I might know what happened.  There are some things you can do in _less_(1) that cause it to stop buffering the file.  For instance, when I do this:

```
nroff -r cR=0 -man /tmp/branden/configuration.nix.5 -Ww | less -R
```

...start searching with `/tarta` immediately, then get impatient and hit Control+C after a second or less, and then try the search again, it doesn't work.  I guess _less_ closes the pipe upon interrupt?  Or every process in the pipeline a.k.a. process group got hit with the SIGINT and so `nroff` stopped _writing_ to the pipe.

But, if I run the command again, retype the search and wait patiently for a few seconds, _less_ dutifully leaps forward to the end of the document where the only match is.

Does the foregoing explain what you saw?
