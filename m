From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Should stdenv's `runPhase` return the phase's exit code?
Date: Fri, 30 Jan 2026 05:09:27 +0000
Message-ID: <478041.c3821834833@nixpkgs.nixlore.dev>
In-Reply-To: <478041@nixpkgs.nixlore.dev>
References: <478041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/478041#issuecomment-3821834833
X-GitHub-Login: blokyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking into this again: it's not as simple as adding a `if [[ $? != 0 ]]` after the phase eval code, because:
- a few built-in phases (e.g. `unpackPhase`) use `exit` when something goes wrong, instead of `return`. i haven't been able to trap/prevent that cleanly yet (i'd love help on this if someone knows)
- custom phases often use `exit` in their code (using ripgrep on nixpkgs right now shows *many* such examples), and this has the same problem as earlier
- we can't just spawn it in a separate shell and then get the exit code from that, because some phases also modify the environment (e.g. `unpackPhase` sets env vars to indicate the folder where the source is located), so it'd be *very* hackish and fragile to try and glue a subshell's env modifications to its parent shell's env

my next plan is to declare a function named exit so that it overrides the default and instead sends a `SIGINT` that can be trapped and hopefully stopped, but i haven't had time to actually set it up and try it. if that doesn't work though, i have no idea :/
