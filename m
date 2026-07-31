From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sage: sage-tests take too long to run (24+ hrs) on aarch64-darwin
Date: Fri, 31 Jul 2026 11:30:57 +0000
Message-ID: <545650.c5142383846@nixpkgs.nixlore.dev>
In-Reply-To: <545650@nixpkgs.nixlore.dev>
References: <545650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/545650#issuecomment-5142383846
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One "low-effort" thing to try would be to upgrade Singular to Release-4-4-1p5. It's unlikely that it would help, but probably easy to do.

The standard path would be to try to enable docbuilding and gather enough information to report an upstream bug. If the error message is cryptic, then this probably means trying to run the failing tests interactively to get more data. That is, if d2t_singular/tropical_lib.doc is the problem, run nix-build with `-K` to keep the build directory in case of failure, then look at tropical_lib.doc and see if you can find the right incantations to run it interactively.

Back in 2021 I had [many good interactions](https://github.com/Singular/Singular/issues?q=is%3Aissue%20state%3Aclosed%20author%3Acollares) with Singular upstream to fix docbuilding for aarch64-linux; the main developer, Hans Schönemann, fixed bugs really quickly once they were reproducible. Sadly he passed away last year, but I have no reason to doubt the current maintainer, as Singular development seems to be progressing nicely.
