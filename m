From: "RafaelKr" <RafaelKr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Tue, 21 Jul 2026 21:48:09 +0000
Message-ID: <490985.c5039377615@nixpkgs.nixlore.dev>
In-Reply-To: <490985@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#issuecomment-5039377615
X-GitHub-Login: RafaelKr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following up on the draft: I've rebuilt my attrTag refactor as a commit series on top of 162b5d33 (your last commit), so it no longer touches or references any of the work that's in question. Branch: **[`traefik-install-routing-attrtag-v2`](https://github.com/RafaelKr/nixpkgs/tree/94103773e63cab18ce565f8eeae729eb46c9a9d4)** ([diff against `162b5d33`](https://github.com/RafaelKr/nixpkgs/compare/162b5d33ca93...94103773e63cab18ce565f8eeae729eb46c9a9d4)). If the trimmed head ends up different from 162b5d33, I'll rebase onto that first.

This comment is long because it carries the reasoning behind each decision. The non-trivial commits carry that same reasoning in their messages, so you can also just go through the series commit by commit.

Same disclosure as before: LLM-assisted, but the design and the reasoning are mine. What I first posted was a proof of concept; since then I've worked it through properly, and every line of these commits has been through my own review.
@jackrosenberg: I'm confident it's in good shape now, but you're right that this is a complex module, and it warrants a careful review rather than taking my word for it.

I understand the concern about LLMs. For this series I can only say that the tests show what the module actually generates, and that Traefik serves it. I'd just like it reviewed like any other patch, and if something is wrong I'd rather know.

A few commits build on TheRealGramdalf's work from this PR and carry his Co-authored-by; since you've asked for those commits to move to their own PR, I checked those pieces especially carefully against the module evaluation and the VM test before keeping them.

For context on why I'm in this module at all: this grew out of #487367 (NetBird). The NetBird stack runs fine behind nginx, but their newer built-in reverse proxy is a separate feature that needs Traefik: the NetBird proxy manages its own certificates, so whatever sits in front of it must not terminate TLS, and [Traefik is the only proxy NetBird supports for that](https://docs.netbird.io/selfhosted/migration/enable-reverse-proxy). That work is still WIP and not yet tested against this series. I'll follow up when it is. I'd like to help move this module forward wherever I can.

### What's in the series

The main goal was to make the mutually exclusive options unrepresentable by construction, instead of having assertions catch them afterwards. The implementation itself stays as close to Traefik's own configuration as possible: if you have used Traefik before NixOS, your existing config should translate almost key for key, and the examples from Traefik's docs carry over directly. The three docs-mirror nodes in the test check exactly that.

Nine small standalone fixes come first (see "What I hit" below), then:

- `install` becomes `attrTag { file; settings }` and the routing side gets `routing.provider = nullOr (attrTag { file; externalFile; directory })`. The mutually-exclusive combinations can't be written any more, so the assertions that policed them drop out. The derived config — `providers.file` from the provider, `experimental.localPlugins` from the plugin packages — is merged in when the config file is generated, instead of being written into `install.settings`.
- `routing.settings` becomes first-class instead of deprecated: it's where a machine's own routing config belongs, and it's what the released `dynamicConfigOptions` rename resolves to, so upgrading users don't land on an option that's scheduled for removal. Named `routing.extraFiles` entries stay for config that has to remain individually identifiable. That's where other modules should contribute, and it's what pangolin already does. `routing.*` has never been in a release, so dropping the migration shim breaks nobody.
- Tests: one node per configuration shape; the generated `--configfile` is asserted directly through an internal readOnly `installConfigFile` option (no ExecStart scraping); three nodes mirror examples from Traefik's v3.7 docs and assert the generated files match them 1:1, with a negative control proving the comparison can fail.
- Two rename-only commits at the very end (`localPlugins` → `localPluginPackages`, `routing.files` → `routing.extraFiles`). Both are names @TheRealGramdalf already chose in this PR, so those commits carry his `Co-authored-by`; I kept his spelling rather than invent a third one. Nothing sits on top of them, so they're easy to drop if you'd rather keep your own names.

`nixosTests.traefik` passes (12 subtests; the container nodes need a daemon with `auto-allocate-uids = true`) and the manual builds. Every intermediate commit evaluates the test suite, so the series bisects. The pangolin module needs no changes beyond the renames, and one commit updates the pangolin and authelia tests to the current option names.

### Why the type-level split

At `162b5d33` the module writes its derived config into the same options users write into: `providers.file` and `experimental.localPlugins` are merged into `install.settings`, and `routing.settings` is copied into a generated `routing.files` entry. Two things follow. `install.settings`' own `{ entryPoints.http.address = ":80"; }` default can never apply, because a default only applies while nothing defines the option and with the default `routing.dir` the module always does; `enable = true` alone yields a config with no entryPoints. And the exclusivity checks have to compare values against defaults, which an explicitly-written default value defeats.

With the attrTag split, options hold only user configuration and the module's own derived values are merged at generation time — there's nothing to tell apart afterwards, and what you write is what Traefik gets:

How the options flow, before and after (diagrams LLM-assisted)
at `162b5d33`, the module writes its derived values into `install.settings` and `routing.files`, the options you also write into; the `:80` default never applies:
```
routing.settings    ──> routing.files."custom-migrated"
routing.dir         ─┐
routing.file        ─┼────────────┐
localPlugins        ─┘            │  written into the option
                                  v
┌─ install.settings (its ":80" default never applies) ───────────────┐
└─────────────────────────────────┬──────────────────────────────────┘
                                  v
                             install file

every arrow is a definition the module writes into an option
```
my attrTag refactor: `install.settings` is read once and nothing is written back into an option, and the routing side ends in its own file(s):
```
┌─ install.settings (plain json.type) ───────────────────────────────┐
└─────────────────────────────────┬──────────────────────────────────┘
                                  │  merged on top:
routing.provider    ──────────────┤    as providers.file
localPluginPackages ──────────────┤    as experimental.localPlugins
                                  v
                          installConfigFile

routing.settings    ─┐
routing.extraFiles  ─┴─> routing file(s)
                         (one merged file — or, under a
                          directory provider, one file per fragment)

both merges happen in the module's let, not by defining an option
```
If we want to expose the derived final install config we still could do so by putting it in a `readOnly` option, e.g. `installConfig` (it can't live under `install`, which is the attrTag), and generating `installConfigFile` from that.

### What I hit at `162b5d33`

Flagging these because they matter independently of the refactor; all are addressed in the series, mostly as standalone one-commit fixes. These are all against `162b5d33`, your last commit and my branch's base. Four of them are already fixed in @TheRealGramdalf's commits (marked below), so those only matter if the rollback lands.

- `install.file` fails eval when set: the exclusivity assertion passes a list to `builtins.all` without a predicate, so any non-default value dies with `expected a Boolean but found the partially applied built-in function 'all'`. (A one-line fix if you keep the current shape; the attrTag makes the assertion unnecessary, so the series removes it.) *Already fixed in TheRealGramdalf's commits.*
- The unreachable `:80` default above. *Already fixed in TheRealGramdalf's commits.*
- With a custom `user` the dataDir tmpfiles rule is skipped (it requires `user == "traefik"`). `/var/lib/traefik` then only appears as a side effect of the `routing.dir` rule, owned by root and mode `0755`, so Traefik can't write its ACME store there; with `routing.dir = null` nothing creates it at all and the unit fails on a nonexistent `WorkingDirectory`. *Already fixed in TheRealGramdalf's commits.*
- A `routing.files` entry without `settings` evaluates to `null` and ships a routing file containing just `null`.
- The unmarked-plugin warning lists the correctly-marked plugins instead of the unmarked ones; the docker warning suggests `services.docker` (the option is `virtualisation.docker.enable`); the docs call the plugins option `services.traefik.plugins`. *Already fixed in TheRealGramdalf's commits.*
- The geoblock docs example can't work: the plugin requires an `api` endpoint and a `cacheSize` it never gets, the entrypoint middleware reference needs the provider-qualified list form, and the `websecure` entrypoint it attaches to is declared without an `address`.
- The routing-route test check can race Traefik's file provider (READY arrives before the routes are loaded), so the series switches it to `wait_until_succeeds`.

One suggestion rather than a bug: I'd drop the new `user` option and keep the fixed `traefik` user. The two sources I checked both run a dedicated `traefik` user: Traefik's own contrib systemd unit, and the released module, which hardcodes `User = "traefik"`. The docker case is what `group`/`supplementaryGroups` already cover. Without a custom user the dataDir tmpfiles rule collapses to one unconditional line (and my dataDir fix above mostly dissolves).

The docs-example tests are the regression guard for the verbatim rendering: [`nixos/tests/traefik.nix`](https://github.com/RafaelKr/nixpkgs/blob/94103773e63cab18ce565f8eeae729eb46c9a9d4/nixos/tests/traefik.nix#L176-L283).

It's your PR and your call. Cherry-pick and build on it if it's useful, or drop it. No hard feelings either way.
