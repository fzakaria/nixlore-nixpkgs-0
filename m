From: "ARitz-Cracker" <ARitz-Cracker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tzdata: Use release timestamp for "now" tests
Date: Mon, 02 Nov 2026 22:04:40 +0000
Message-ID: <582265.c6589624390@nixpkgs.nixlore.dev>
In-Reply-To: <582265@nixpkgs.nixlore.dev>
References: <582265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582265#issuecomment-6589624390
X-GitHub-Login: ARitz-Cracker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does it work for you? Fails for me just as it does without the change:
> 
> ```
> $ nix build github:NixOS/nixpkgs/pull/582265/merge#tzdata -L
> ...
> tzdata> zones America/Phoenix and America/Vancouver identical from now on
> tzdata> zones America/Mexico_City and America/Edmonton identical from now on
> tzdata> zones America/Jamaica and America/Winnipeg identical from now on
> tzdata> make: *** [Makefile:1014: now.ck] Error 1
> ```

My bad, some weird caching thing must have happened with me before, re-running the build as you have sets `SOURCE_DATE_EPOCH` to the time where the build started. Though perhaps instead of invoking `awk`, we could grab the mtime of `NEWS` or `version`.
