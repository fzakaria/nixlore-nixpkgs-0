From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Systemd componentization
Date: Sat, 14 Feb 2026 18:33:43 +0000
Message-ID: <490412.c3902329839@nixpkgs.nixlore.dev>
In-Reply-To: <490412@nixpkgs.nixlore.dev>
References: <490412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490412#issuecomment-3902329839
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe I picked the wrong week to get my hands dirty with systemd stuff!

Moving `systemd` to be per-kernel sounds radical — in particular, I'm thinking of the packages that depend on it for executables. Patching those packages to use `/run/current-system/systemd` or equivalent would be even worse for non-NixOS consumers than what this PR does. But if you folks have a plan, I'll be interested to see what comes next. (From what little I've seen, maintaining dramforever's patch downstream looks like the cleaner approach, but I trust that you've weighed the pros and cons there more deeply than I have.)

> @arianvp mentioned that upstream have landed changes to make building `libsystemd` by itself easier; maybe we can make use of those?

It's already pretty easy! Just setting `ninjaFlags` as I do in this PR cuts down dramatically on the build steps; not sure what else to hope for. Most of the patching and fussiness here is not about getting the isolated library build, but rather about making sure the isolated build doesn't look for other systemd files in its own prefix, and about making sure that tools like `systemd-path` are in exact agreement with the paths that the library provides to clients.

> FWIW, we wouldn't need a split output for `systemd-timesyncd` to stop using it by default

Oh, I know. Like I said, timesyncd was a proof of concept. I wanted to get exactly this feedback before I invested any more time into doing the same thing for a bunch of the other binaries, with the main benefit being that some of those components would remove some run-time dependencies from the base package, even if they all continue to have the same set of build-time dependencies.

It seems like I should pause this thread until @ElvishJerricco makes his next move, though, and see what of my work continues to be applicable after the dust settles.
