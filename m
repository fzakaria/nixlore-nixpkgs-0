From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rpi-imager: 2.0.6 -> 2.0.8
Date: Sun, 24 May 2026 10:25:55 +0000
Message-ID: <517346.c4528103919@nixpkgs.nixlore.dev>
In-Reply-To: <517346@nixpkgs.nixlore.dev>
References: <517346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517346#issuecomment-4528103919
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thesn10 I would like to say first that I deeply appreciate your thorough reply. Indeed this is a matter of personal taste and since I'm already the maintainer of a package and a committer in Nixpkgs it is harder to perform such an opinionated change. Below is my honest reply to your comments:

> If upstream rewords this comment, or just changes one letter, your patch BREAKS.

You are correct, but upstream changing only comments is still a rare event I'd prefer handling with merge conflicts on my clone of their repo.

> How is this `APPLE OR TRUE` easy to read?

It is supposed to be a compromise between (a) making the diff hunk more likely to apply after upstream makes changes to other parts of the file and (b) make the patch more readable then a `substituteInPlace`.

> I don't know why you didn't just patch include curl directly, because that's actually what we are editing

I agree, but the intention behind the original approach is to make it easier for upstream to decide in the future to allow external dependencies to be used, as I strongly believe this is the correct way for upstream too to handle dependencies. This is also my way to signal this to other Nixpkgs users of the package, by using a patch and not a `substituteInPlace` call.

> You are making the `$EDITOR src/CMakeLists.txt` command look like its just some quick one liner

I agree, I just personally don't find editing CMake files with an `$EDITOR` that hard, especially when my `$EDITOR` is not `substituteInPlace` :).

> Meanwhile, the substituteInPlace workflow looks like this:
> 
> > $EDITOR package.nix
> 
> DONE. no cloning the source repository.

I think that checking the changes to the upstream `CMakeLists.txt` file are as desired is harder without cloning the original repository.

> no tediously copying all the broken patch changes over.

In comparison, I find it at least just as tedious to _test_ the `substituteInPlace` calls  with running `nix build` while another change to the Nix expression must be added (something like a `preConfigure = "cat CMakeLists.txt; exit 1"`).

> no regenerating patch and hash.

There's no hash in my workflow - it is a vendored hash.

> no breaking every update.

`substituteInPlace --replace-fail` can still break every update.

> There is another PR that made the changes using a patch: #522022
> I would be thankful if you review and approve that PR, instead of mine.

Thanks for linking to it! TBH apparently I'm not an official maintainer of this package, I just care about it because I care about the Raspberry Pi sub-ecosystem in Nixpkgs, and I reply fast to Nixpkgs review requests.
