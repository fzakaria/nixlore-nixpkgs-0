From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages: Migrate to rocm-systems/rocm-libraries monorepos
Date: Mon, 16 Mar 2026 15:19:15 +0000
Message-ID: <500021.c4068443344@nixpkgs.nixlore.dev>
In-Reply-To: <500021@nixpkgs.nixlore.dev>
References: <500021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500021#issuecomment-4068443344
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for working on this. Definitely we should swap to fetching from the monorepos.

Not a fan of the extra custom mkDerivation wrapper. A custom impl for just our consumers that has a fairly simple usecase of filling in src info adds extra cognitive overhead learning a ROCm specific abstraction for anyone who wants to make a change here. Whenever you see a custom mkXXXDerivation it's unclear if it makes some trivial tweaks, has a wholly custom set of phases, etc, and then you read it and puzzle through the meta updates and src and see that it doesn't.

The updater here is introducing new fiddly unsafeGetAttrPos work instead of the existing `update-source-version` helper. I see this is necessary to work around how you now have version in one place, so you have to handle updating *only* the hash, so the reusable in tree logic doesn't fit, but it's not a great tradeoff.

**Why not just update the inline `fetchFromGitHub` in each package?**  
What's the upside here? In what way does this abstraction make someone's life better working on the package set in the future?

Alternatively, trying to imagine something in the direction of this PR that feels cleaner and skips much of the custom work, although I'm still unsure:

1. A script that generates at top level in `rocm-modules` `src.json` or `src.nix`.
  a. The update script could optionally fetch each monorepo fully once and generate the right hashes by using that tmp local clone as the remote for the subsequent sparse checkouts for speed.
  b. Doesn't need unsafeGetAttrPos etc source updating reinvention because it's not updating hashes in place
  c. Fairly similar to approaches we do have in-tree like `python-modules/torch/source/src.nix` and generated source trees in scopes.
2. `rocmSources` is available in the scope, built from the `src.json`/`src.nix`
3. Packages can `inherit (rocmSources.hipblaslt) src version sourceRoot;` instead of an inline definition. Packages stay standard mkDerivation.

What do you think? This keeps the package structure closer to standard while still achieving some DRY.  
@NixOS/rocm anyone else have thoughts here?
