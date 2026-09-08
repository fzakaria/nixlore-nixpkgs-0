From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scalable-cli: init at 1.0.0
Date: Tue, 08 Sep 2026 21:25:23 +0000
Message-ID: <556378.r5147158578@nixpkgs.nixlore.dev>
In-Reply-To: <556378@nixpkgs.nixlore.dev>
References: <556378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556378#pullrequestreview-5147158578
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package path fits guidelines
- [x] package name fits guidelines
- [x] package version fits guidelines
- [x] package builds on x86_64-linux
- [ ] executables tested on x86_64-linux
- [x] `meta.description` is set and fits guidelines
- [x] `meta.license` fits upstream license
- [x] `meta.platforms` is set
- [x] `meta.maintainers` is set
- [x] `meta.mainProgram` is set, if applicable.
- [x] build time only dependencies are declared in `nativeBuildInputs`
- [x] source is fetched from an official or trusted location
- [x] source is fetched using the appropriate function
- [x] the motives for any special packaging choices are documented
- [x] the list of `phases` is not overridden
- [x] when a phase (like `installPhase`) is overridden it starts with `runHook preInstall` and ends with `runHook postInstall`.
- [x] patches have a comment describing either the upstream URL or a reason why the patch wasn't upstreamed
- [x] patches that are remotely available are fetched rather than vendored

w.r.t. the mainProgram, should be safe:

```shell
$ nix-locate --regex bin/sc$
spraycharles.out                                  4,090 x /nix/store/r5yagnxc9mngyx9b3889snaalw16j2kb-spraycharles-2.0.2/bin/sc
snicat.out                                    4,717,016 x /nix/store/136ibc8q9sy77c7jw02fy7bhmq6p1xaz-snicat-0.0.1-unstable-2024-09-05/bin/sc
smartcat.out                                  5,715,184 x /nix/store/va6sjpbsapx3pqcqpz3ggb00v9wbnnqq-smartcat-2.2.0/bin/sc
sc.out                                          345,136 x /nix/store/hjds8b7ganng0iirhlac3psgxn3y75fq-sc-7.16_1.2.0/bin/sc
lessc.out                                     3,458,972 x /nix/store/v3q01kjz30swvjz5xjh2hynx7cp41j21-lessc-4.9.0/lib/lessc/node_modules/.pnpm/sauce-tunnel@2.5.0/node_modules/sauce-tunnel/vendor/darwin/bin/sc
lessc.out                                     3,512,848 x /nix/store/v3q01kjz30swvjz5xjh2hynx7cp41j21-lessc-4.9.0/lib/lessc/node_modules/.pnpm/sauce-tunnel@2.5.0/node_modules/sauce-tunnel/vendor/linux/bin/sc
lessc.out                                     3,298,752 x /nix/store/v3q01kjz30swvjz5xjh2hynx7cp41j21-lessc-4.9.0/lib/lessc/node_modules/.pnpm/sauce-tunnel@2.5.0/node_modules/sauce-tunnel/vendor/linux32/bin/sc
```

zooming out a bit: should this be added to nixpkgs?

* https://github.com/ScalableCapital/scalable-cli
* https://repology.org/project/scalable-cli/versions (only on AUR as of writing)
* https://de.scalable.capital/en
* https://en.wikipedia.org/wiki/Scalable_Capital

While the platform is well established, the tool seems very new. 
Would it make more sense to distribute this as a flake until a userbase is established?

NGL, it also kinda gives me the ick: it deals with kid accounts, retirement, agentic, and crypto.
That is a value judgement however.

I'm not against merging this, but I would like the opinion of a second committer
