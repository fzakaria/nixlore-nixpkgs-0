From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.cc-wrapper.supported: update list of aliases
Date: Tue, 09 Sep 2025 16:31:44 +0000
Message-ID: <441108.c3271460997@nixpkgs.nixlore.dev>
In-Reply-To: <441108@nixpkgs.nixlore.dev>
References: <441108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441108#issuecomment-3271460997
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This will break CI's Eval during the attrpath generation step. During that step, aliases can't be present, otherwise they will break.

Here is my proposal that I think works:

Structured data for aliases goes in `__aliases` at top level or in a scope; e.g.

```nix
__aliases = {
  hottest-program-of-1999 = mkBrokenAlias "25.11";
  abandoned-upstream = mkDeprecatedAlias "25.11";
  libpointless = mkUnusedAlias "25.11";
  unloved = mkUnmaintainedAlias "25.11";
  firefox_3 = mkInsecureAlias "27.11"; # lone remaining user was very passionate
  # These warn in 25.11, throw in 26.05 or if `!config.allowAliases`.
  renamedPackage = mkRenameAlias "25.11" "renamed-package";
  complicatedFull = mkAlias {
    since = "25.11";
    message = "use `complicated.override { … }` to set feature flags";
    # Without `package`, this would be an unconditional `throw`.
    package = complicated.override {
      withBells = true;
      withWhistles = true;
      withKitchenSink = true;
    };
  };
};
```

If we do the per‐version files, then they can get versions of these functions that pre‐apply the versions.

These functions don’t actually return things that throw or warn, just structured data representing the alias. When we tie together a scope to inject splicing and so on, we also populate it with the appropriate values corresponding to the contents of `__aliases`. *Ideally,* we include throws even if `!config.allowAliases`, and ensure that `callPackage` detects `__aliases ? name && !config.allowAliases` and give a useful error; the only issue I can imagine this having is perf. We’d probably want a `lib.removeAliases someScope` convenience function; in an ideal world, `tests.cc-wrapper.supported` would do something like `lib.filter (lib.meta.availableOn stdenv.hostPlatform) (lib.removeAliases llvmPackageSets)`.

Then, we’d also ensure that any aliases with a `since` that are due for removal will fail CI – I guess we could simply include them even if `config.allowAliases`, or something? – and document dropping them in the release wiki.

How does that sound? I think this makes the common case convenient and easy, and prevents ugly `config.allowAlias` conditionals in package sets. It won’t work if you’re doing package sets in ways that also break splicing etc., but that seems like a reasonable nudge to have.
