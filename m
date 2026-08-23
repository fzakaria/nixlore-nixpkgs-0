From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik: update and revamp module
Date: Sun, 23 Aug 2026 12:09:40 +0000
Message-ID: <553100.c5385921679@nixpkgs.nixlore.dev>
In-Reply-To: <553100@nixpkgs.nixlore.dev>
References: <553100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553100#issuecomment-5385921679
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay!

> I'm genuinely curious; which examples are you referring to?

These are the usages of empty curly braces I found:

- `api: {}` to enable the API/dashboard ([docs](https://doc.traefik.io/traefik/reference/install-configuration/api-dashboard/))
- `http3: {}` on an entrypoint ([docs](https://doc.traefik.io/traefik/reference/install-configuration/entrypoints/)). This is the current form. The removed one is the traefik v2 `experimental.http3` flag you were thinking of
- `metrics.prometheus: {}` ([docs](https://doc.traefik.io/traefik/reference/install-configuration/observability/metrics/))
- `ping: {}` to enable the `/ping` health-check endpoint ([docs](https://doc.traefik.io/traefik/reference/install-configuration/observability/healthcheck/))
- `providers.docker: {}` to enable the Docker provider with defaults ([docs](https://doc.traefik.io/traefik/reference/install-configuration/providers/docker/))
- `tls: {}` on a router to enable TLS with defaults ([docs](https://doc.traefik.io/traefik/routing-configuration/http/tls/overview/))

From my understanding the thing you most care about is end user usability. And you're right with that. Also I agree, that I'd like to work through the `search.nixos.org` options.

Filtering `{}` out at generation time folds "on with defaults" into "unset". You try to handle this case with your `install.settings` note that is asking the users to write `attr = true` instead of `attr = {}`, but that's a module-specific conversion you have to discover in the docs / on `search.nixos.org`. IMO it's easy to miss and adds mental overhead versus translating an existing Traefik config as-is. The worst thing though, it is silent and thus hard to debug. You would only notice it if your config doesn't behave as expected or if you look at the effective config file.

Not a blocker, I just think it hurts usability and you could easily work around it by moving the 
option merging logic out of the `options.services.traefik.install.file.default` to a variable 
which is defined above each `options` and `config`. You can see what I mean at `installFile` in my commit https://github.com/RafaelKr/nixpkgs/commit/4ad173fe0282c99cf501023cd05f73baac8ae842

This would simplify your implementation a lot as you can easily differentiate the user defined options from the default options.

> Less need for documentation of how options merge, everything is visible on `search.nixos.org`

Unfortunately my time is limited today, so I'll just drop a discoverability comparison of your option interface and mine.
It's using https://github.com/NuschtOS/search (which, unlike `search.nixos.org`, unfortunately doesn't allow to search inside the option description).

- Yours at 4ff7df0e: https://rafaelkr.github.io/nixos-search/pr553100-vs-attrtag/options?scope=PR%20%23553100%20(4ff7df0e)
- Mine at 7c01005a: https://rafaelkr.github.io/nixos-search/pr553100-vs-attrtag/options?scope=attrTag%20(7c01005a)

Mine still contains the plugin logic which was part of #490985, so the comparison is not fully clean.

> ...Or simply look at install.settings.providers.file.filename on https://`search.nixos.org`, and see that the default value is something along the lines of json.generate { } routing.file

I don't know if this was possible with an earlier version of your PR, but now `install.settings.providers.file.filename` doesn't lead me to an option anymore, which would let me find the `json.generate` logic. Or are you referring to `routing.file` which gives me a hint about `routing.settingsDrv` which shows me the (pretty hard to read) settingsDrv logic?

All in all this comes down to two design styles: I model each file-provider scenario as its own typed option. `routing.provider.file` (Nix-generated), `routing.provider.externalFile` (a file you manage yourself), `routing.provider.directory` (a watched dir) and let the type pick exactly one. Yours does it with `routing.file` and `routing.dir` and an assertion. Both work, I just find the explicit split easier to read and discover. Curious what you think.
