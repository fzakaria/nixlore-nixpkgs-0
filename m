From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/traefik: update and revamp module
Date: Wed, 26 Aug 2026 21:20:18 +0000
Message-ID: <553100.c5431254801@nixpkgs.nixlore.dev>
In-Reply-To: <553100@nixpkgs.nixlore.dev>
References: <553100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553100#issuecomment-5431254801
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> These are the usages of empty curly braces I found:
> 
>     * `api: {}` to enable the API/dashboard ([docs](https://doc.traefik.io/traefik/reference/install-configuration/api-dashboard/))
> 
>     * `http3: {}` on an entrypoint ([docs](https://doc.traefik.io/traefik/reference/install-configuration/entrypoints/)). This is the current form. The removed one is the traefik v2 `experimental.http3` flag you were thinking of
> 
>     * `metrics.prometheus: {}` ([docs](https://doc.traefik.io/traefik/reference/install-configuration/observability/metrics/))
> 
>     * `ping: {}` to enable the `/ping` health-check endpoint ([docs](https://doc.traefik.io/traefik/reference/install-configuration/observability/healthcheck/))
> 
>     * `providers.docker: {}` to enable the Docker provider with defaults ([docs](https://doc.traefik.io/traefik/reference/install-configuration/providers/docker/))
> 
>     * `tls: {}` on a router to enable TLS with defaults ([docs](https://doc.traefik.io/traefik/routing-configuration/http/tls/overview/))


I did a [search on github](https://github.com/search?q=lang%3Anix+%22services.traefik%22+AND+%22%7B%7D%22&type=code) and it seems there are people using empty attribute sets in their configurations (these results do not include `{ }`)

> From my understanding the thing you most care about is end user usability. And you're right with that. Also I agree, that I'd like to work through the `search.nixos.org` options.

Yes. I would like the module to be powerful, readable, and maximally flexible - Traefik is used in some pretty wacky setups, and I would like the module to support as many of those as possible on the configuration layer - let the user tweak things, don't let what the module does get in the way.

> Filtering `{}` out at generation time folds "on with defaults" into "unset". You try to handle this case with your `install.settings` note that is asking the users to write `attr = true` instead of `attr = {}`, but that's a module-specific conversion you have to discover in the docs / on `search.nixos.org`. IMO it's easy to miss and adds mental overhead versus translating an existing Traefik config as-is. The worst thing though, it is silent and thus hard to debug. You would only notice it if your config doesn't behave as expected or if you look at the effective config file.

I do agree it does hurt usability. I personally think this is just bad design on the part of Traefik (or perhaps a consequence of yaml), but I don't think it's likely to change.

> Not a blocker, I just think it hurts usability and you could easily work around it by moving the option merging logic out of the `options.services.traefik.install.file.default` to a variable which is defined above each `options` and `config`.

The other approaches I've considered:
- Add `warnings` to detect uses of empty attribute sets for the known valid uses you mentioned. Manual, but it would get the job done without major complexity
- Modify the merge logic/type of the submodule
  - Set the `freeformType` such that it does not allow empty attribute sets/lists/nulls. If the freeform type doesn't apply to explicitly typed options, then exclusivity can be guaranteed 
  - The cleanest solution I've been able to theorize is filtering empty attribute sets only if they have the `mkOptionDefault` priority. I'm not sure if this is actually possible or not, since you would need access to the `valueMeta` or similar
  - It might be possible to filter only the `options = {}` portion of the submodule, such as with `apply`. I haven't explored that very thoroughly
  - This might be relevant? https://github.com/NixOS/nixpkgs/blob/99b0af39a0ff8239eedfb2d6b636e91b3795cf97/lib/types.nix#L231-L235

The thing I dislike about a variable is that it has to be either documented manually or the user needs to be able to read the source code. More info below.

> > ...Or simply look at install.settings.providers.file.filename on https:/search.nixos.org, and see that the default value is something along the lines of json.generate { } routing.file
> 
> I don't know if this was possible with an earlier version of your PR, but now `install.settings.providers.file.filename` doesn't lead me to an option anymore, which would let me find the `json.generate` logic. Or are you referring to `routing.file` which gives me a hint about `routing.settingsDrv` which shows me the (pretty hard to read) settingsDrv logic?

I must have accidentally changed that. I'll add that back in on my next round of fixes.

> All in all this comes down to two design styles: I model each file-provider scenario as its own typed option. `routing.provider.file` (Nix-generated), `routing.provider.externalFile` (a file you manage yourself), `routing.provider.directory` (a watched dir) and let the type pick exactly one. Yours does it with `routing.file` and `routing.dir` and an assertion. Both work, I just find the explicit split easier to read and discover. Curious what you think.

While it doesn't make as big of a difference for the `file` provider alone, my approach makes a little more sense when Traefik plugins are taken into account. Having that logic accessible in the option docs makes it much more extensible, and allows other modules like `pangolin` to do their thing without extra hacks and workarounds. This PR is more about laying the groundwork for that to be possible, since implementing it all at once made review/merging harder.
