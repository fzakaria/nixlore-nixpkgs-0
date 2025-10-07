From: "trueNAHO" <trueNAHO@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: establish builtins prefix convention for prelude
Date: Tue, 07 Oct 2025 08:58:02 +0000
Message-ID: <449123.c3375873224@nixpkgs.nixlore.dev>
In-Reply-To: <449123@nixpkgs.nixlore.dev>
References: <449123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449123#issuecomment-3375873224
X-GitHub-Login: trueNAHO
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> AFAICT, this has been implemented in [nix-community/nixd#721](https://github.com/nix-community/nixd/pull/721). We already have nixf-diagnose in CI now, so this is just a question of updating nixd in nixpkgs, waiting for it to reach the channel, updating the pin, running it via nixf-diagnose.
>
> [...]
>
> Thus, I think we shouldn't do any of this PR.

If it merely enforces the treewide removal of the builtins prefix for all prelude attributes, then the main point of this proposal has not been addressed yet:

> Beyond establishing builtins prefix conventions, this proposal should decide whether to add more attributes to the prelude or discourage existing ones. For example, should `builtins.fromJSON` be added, or should `fromTOML` be discouraged in favor of `builtins.fromTOML`? Since expanding the prelude increases language complexity, this requires careful consideration.

For example, following up on the https://github.com/NixOS/nixpkgs/pull/449123#discussion_r2406052818 discussion, one possible prelude convention could be:

| Use `builtins` | Omit `builtins` |
|----------------|-----------------|
|
- `builtins.baseNameOf`
- `builtins.derivation`
- `builtins.derivationStrict`
- `builtins.dirOf`
- `builtins.fetchGit`
- `builtins.fetchMercurial`
- `builtins.fetchTarball`
- `builtins.fetchTree`
- `builtins.fromTOML`
- `builtins.isNull`
- `builtins.placeholder`
- `builtins.removeAttrs`
- `builtins.scopedImport` |
- `abort`
- `break`
- `false`
- `import`
- `map`
- `null`
- `throw`
- `toString`
- `true` |

*For example, `builtins.baseNameOf` should always use the `builtins` prefix, while `abort` should never. That means, all prelude attributes in the "Use `builtins`" category should ideally be removed from the prelude, although this should practically not be done any time soon.*

Furthermore, we should carefully consider extending the prelude:

> As pointed out in https://github.com/NixOS/nixpkgs/pull/447402#discussion_r2392119145, it seems inconsistent that `builtins.fromTOML` is in the prelude while `builtins.toJSON` is not. I suppose this stems from historical reasons to avoid breaking language changes.

Enforcing the convention this proposal is trying to establish can be done at a later stage:

> with enough effort this _could_ be enforced by a linter. I'm not opposed to discussing what the ideal style should be, assuming there is one; that way someone can go off and implement linting rules for that ideal style.
