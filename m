From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bats: use writeText instead of passAsFile
Date: Wed, 25 Mar 2026 23:04:33 +0000
Message-ID: <498267.c4130389656@nixpkgs.nixlore.dev>
In-Reply-To: <498267@nixpkgs.nixlore.dev>
References: <498267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498267#issuecomment-4130389656
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The goal of this PR is to move towards being able to enable `structuredAttrsByDefault` on `nixpkgs`, and the `tests.libraries` break (silently) when they are enabled because `passAsFile` does not work and `$<var>Path` is not set. (I'm surprised that the `bats` executable allows itself to be called without error on a file that does not exist, that seems like a footgun).

When `__structuredAttrs` is enabled (as I explicitly did in my first iteration), variables are "passed" to the builder via an `.attrs.sh` file that allows them to be arbitrarily large, obviating the use of `passAsFile`. Using the shell builtin `printf` allows it to be dumped safely into a file as well, so together this allows the build to work with `__structuredAttrs` (but only with `__structuredAttrs`).

A reviewer on a different, similar, PR suggested using `toFile` instead where possible and I think it's nicer to not have to explicitly set `__structuredAttrs`, or think of a temporary file location to put in the `$<var>Path` variable, so I changed to this implementation for this PR as well. But either should work.

Looking at it again I'd prefer to move the `testScript` variable into a `let` binding and not pass it to the `runCommand` builder at all, but that's just a matter of taste I suppose.

I also noticed that if you try to call `getExe` on `bats.withLibraries [ ... ]` you get an eval warning - how would you feel about letting `withLibraries` inherit `meta.mainProgram` from `bats` itself?
