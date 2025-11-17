From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rubyPackages: Add version regression checks + fix regressions
Date: Mon, 17 Nov 2025 16:43:33 +0000
Message-ID: <461637.c3542861421@nixpkgs.nixlore.dev>
In-Reply-To: <461637@nixpkgs.nixlore.dev>
References: <461637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461637#issuecomment-3542861421
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not sure we can do anything about rails, we are in the same situation as `python.withPackages`

My ~~2¢~~ 20$ on the matter:

 - No packages within Nixpkgs should depend on `rubyPackages.rails`
 - Relying on `rubyPackages.*` is likely insufficient for pretty much all rails-type use-case

The only reason I can see that a "bare" `rails` package *could* be useful in a distribution package set, is to get the `rails` CLI app... And maybe the most trivial tests.

*If* the `rails` CLI is useful for end-users, having a discrete `rails` "gemset" and exposing it as a package would be helpful here to prevent the package set from being blocked on version constraints.

Relatedly, another big constraining package set seems to be `cocoapods`. The thing I don't know about, and would require pinging the `cocoapods` maintainers in Nixpkgs, is if the `cocoapods` in `rubyPackages` is even used anymore. There is a whole other gemset (`pkgs/by-name/co/cocoapods/gemset.nix`) for it.

*Similarly* to all that, `jekyll` might be something that can be removed from `rubyPackages`, as it has its own gemset (`pkgs/by-name/je/jekyll/*/gemset.nix`).

Removing those might be a tad awkward, we should make sure `rubyPackages` gets an appropriate alias to guide users about why the things are removed.

It might make sense to review `find . -name gemset.nix` and see what else has its own package set, and move them out of the "main" one.

For gems that have their own `gemset`, the `Gemfile` for `rubyPackages` should include a line like `# gem "foobar" has its own gemset.nix`. Just so well-meaning users don't add the "top-level" packages back later down the line.

Though this also needs to be done with care, and gems that are more like libraries than "programs" might be preferred to be kept in `rubyPackages`, unless they look like they might become a burden constraints-wise.

I hope this all makes sense, those are just raw thoughts I had while thinking and working on the problem. Feel free to ping me if anyone else opens PRs trying to cleanup the `rubyPackages` situation a bit.
