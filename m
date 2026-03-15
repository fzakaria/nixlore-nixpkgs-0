From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlive.bin: inherit arguments from texlive
Date: Sun, 15 Mar 2026 09:39:18 +0000
Message-ID: <499903.c4062663078@nixpkgs.nixlore.dev>
In-Reply-To: <499903@nixpkgs.nixlore.dev>
References: <499903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499903#issuecomment-4062663078
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we could just pass _all_ the TeXLive args to bin, given how this is used. 

Or maybe even: 
* main expression has `...` in the argument list, and `@ args`
* main expression does `newScope` with all of its args and use the result to call bin
* bin loses `@ args` and just gains a `let` to use the passed asymptote
