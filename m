From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik: update and revamp module
Date: Mon, 17 Aug 2026 02:41:19 +0000
Message-ID: <553100.c5311156382@nixpkgs.nixlore.dev>
In-Reply-To: <553100@nixpkgs.nixlore.dev>
References: <553100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553100#issuecomment-5311156382
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you please elaborate why you're using those default options which introduce so much evaluation logic (you call it "glue") on the option level instead of having "dumb" options and merge conditionally on the config level?

It's for a few reasons, but part of why I took this approach is because Traefik is somewhat unique in the way it handles configuration - it has several different providers, and each can provide configuration in one way or another. All of these providers, however, eventually boil down to the `install` configuration.

Since `install` configuration methods are mutually exclusive, adding a `dynamic` file provider is not just as simple as passing `--providers.file.filename=/path/to/file.yaml`  - it _must_ be part of the `install` file instead. This means merging with the user's configuration, which is typically done in the `config = {...}` section.

Stepping back from the development perspective, think about an end user. Imagine the user doesn't know how to read Nix source code yet, and is migrating from another platform like docker. If you were that user, would you prefer to:
- Read the NixOS manual to learn what sections of the install configuration the module touches, and in which circumstances
- Learn to read the source code of the module
- ...Or simply look at `install.settings.providers.file.filename` on https://search.nixos.org, and see that the default value is something along the lines of `json.generate { } routing.file`

While this is a cherry-picked scenario, I've spent enough time learning enough different things in life from scratch to know that having the information _right there_ can make all the difference. Is it more work on the part of the module maintainers? Yes. But I think it's better for the maintainer to put in a little extra work so that every single person who ends up using the module has a better experience.

> Don't get me wrong, this is a serious question as I tried to wrap my head around it since the #490985 PR and just don't understand the reason behind it.

No worries. I realize this approach is slightly unorthodox, but I genuinely think it is a better way of doing it.

> To me it feels like it makes things much more complicated than they need to be. And it feels unintuitive to my understanding of options as the declaration- and config as the evaluation-layer.

Not sure I can add much here that I haven't said elsewhere.

> I think all that glue could be moved to the config layer and it would simplify reading the module code a lot. 

It would, but as I mentioned above that's not necessarily a good thing.

> Also using the module would be more intuitive, ...

At risk of repeating myself, using the module might be more intuitive _**if**_ you can read the source code.

> ...especially because you could drop your converge logic which filters out `{}` (empty attrsets), which is valid traefik syntax and is used in even the most basic examples in their documentation.

_(Warning: pseudocode below)_

I'm genuinely curious; which examples are you referring to? I checked while I was developing this, and couldn't find anything indicating this was the case. In my time using Traefik with docker, I can only ever recall one instance of using `{}` - which was for the experimental setting enabling `http3` (I think - it may have been some other experimental setting though). The only reason I remember that is because I found it odd that an empty attribute set meant something, and that `experimental.http3 = true` also worked just as well. I think the reason for that was because defining any of the settings underneath like `experimental.http3.cachesize` would implicitly enable `http3`.

Said option has since been removed (it is now enabled by default), and I have never encountered a situation in which an empty value has been required.

> So "translating" existing traefik config to their nixos module counterpart would be more or less 1:1.

This is one of the other reasons I took a different approach - the `extraFiles` interface is intended to somewhat mimic the `docker` provider, which uses labels. Each service can have its own submodule, which keeps configuration segmented.

This provides a number of benefits when actually using Traefik as a proxy - each service has its own file, which can be inspected, copied and modified imperatively, all while (hopefully) seamlessly meshing with the rest of NixOS. Declarative is great, but the reason the routing provider exists is so that changes in it don't require a restart of the primary daemon. My implementation takes it a step further by not requiring a `nixos-rebuild` - if you need to quickly fix something but rebuilding the whole NixOS configuration takes time (e.g. a package needs to be compiled), you can do so. Need to take down a specific service for security purposes? Delete the symlink. The changes will sync back up when you rebuild the system next, after you've hardened the proxy configuration.

I do admit that this is a potential downside, but unless there is significant use of empty values I don't think it's an issue. If so, there's some trickery I can pull to differentiate empty option defaults from empty values set by the user

- - - 

Misc benefits:
- Less need for documentation of how options merge, everything is visible on `search.nixos.org`
- Almost all merge logic can be _easily_ tweaked by the end user, without waiting for a PR to be drafted and reviewed. Just set the option which contains the logic
- All merge logic is handled cleanly, with each option depending on the next until it hits `--configfile`. Without this approach, it would be a bunch of boolean logic with a few arbitrary conditions. This way it's nearly impossible for that logic to fail in a way that prevents a configuration from working properly, and there are very few "implementation details" to worry about
