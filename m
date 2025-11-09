From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [RFC] Hash overriding of fetcher-constructed FODs?
Date: Sun, 09 Nov 2025 12:58:43 +0000
Message-ID: <459651.c3508276236@nixpkgs.nixlore.dev>
In-Reply-To: <459651@nixpkgs.nixlore.dev>
References: <459651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/459651#issuecomment-3508276236
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To check my understanding:
- Currently, FOD packages have a `outputHash` attribute (accessible on the final package and its `finalAttrs`) and a `hash` argument, which is not accessible on the final package.
- `hash` and `outputHash` are usually identical, unless the `hash` argument is an empty string, in which case `outputHash` is set to `lib.fakeHash`.
- If one was to override a FOD-package today, they would override the `outputHash` attribute manually.

Option 2 — promoting `hash` to an actual derivation attribute and using `<FOD>.overrideAttrs` to override it — makes the most sense to me. It has a little bit of redundancy (both `hash` and `outputHash` being derivation attrs), but is the most intuitive to work with.

### Off topic thought

Having input args accessible as derivation attrs is convenient and intuitive for overriding, however having them directly affects package rebuilds, create build-time environment variables, etc, feels wrong.

Do we need a mechanism similar to `passthru`, where we can blacklist mkDerivation attrs from being passed down to `builtins.derivation`?

E.g.
```nix
# Simplified
mkDerivation =
  {
    extraPassthrus ? [],
    passthru ? {},
    ...
  }@args:
  builtins.derivation (
    builtins.removeAttrs args (extraPassthrus ++ [
      "extraPassthrus"
      "passthru"
    ])
  )
  // lib.genAttrs extraPassthrus (x: args.${x})
  // passthru;
```
That way attributes can be part of `finalAttrs` without (directly) affecting the actual derivation, and without needing to do the `finalAttrs.passthru` dance.
