From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch-scripts: reduce closure sizes
Date: Sat, 13 Dec 2025 00:09:35 +0000
Message-ID: <462164.c3648565874@nixpkgs.nixlore.dev>
In-Reply-To: <462164@nixpkgs.nixlore.dev>
References: <462164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462164#issuecomment-3648565874
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm against the bash-to-dash conversion, since understanding the difference between the two seems like a bug factory to me. We have so much code in bash, and the difference in startup time in non-performance-sensitive code isn't worth the cost to maintenance.

Same sentiment. The rest of stdenv and most other scripts are written in bash and if we have some scripts that use dash instead, it is really easy to slip something by in review and testing and break things. This also makes reviewing harder and really easy to give wrong advise in review when not paying 110% attention.

> The savings come from trimming the script itself, but also dropping `bash`, `bash-interactive`, `gnused`, & `readline` in favor of `dash`.

Why is any of that using bash-interactive? We should replace that with the plain bash I am guessing from there comes most of the close size.

I am doing that in #470300

> Not to mention it should execute a bit faster without Bash’s overhead [baeldung.com/linux/dash-vs-bash-performance](https://www.baeldung.com/linux/dash-vs-bash-performance)

I don't think this is relevant in practice. If speed is really a concern, we should rewrite the script in eg. rust.

> Okay. I will cherrypick into a different pull request as out-of-scope, tho I don’t think the review is hard. The Bashisms here are mostly using Bash’s `[[` over POSIX `[`/`test`

I don't think that is an improvement. `[` is really easy to be used wrong. `[[` fixes some of those things and is generally easier to be used right.
