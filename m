From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] meta.problems: Custom package problems [RFC127]
Date: Mon, 16 Feb 2026 20:41:02 +0000
Message-ID: <478539.rc2813977483@nixpkgs.nixlore.dev>
In-Reply-To: <478539.patch.27dd4344807c@nixpkgs.nixlore.dev>
References: <478539@nixpkgs.nixlore.dev> <478539.patch.27dd4344807c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478539#discussion_r2813977483
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/using/configuration.chapter.md b/doc/using/configuration.chapter.md

_Originally posted by @ConnorBaker in https://github.com/NixOS/nixpkgs/issues/478539#issuecomment-3812890548_

> @ConnorBaker Would you like some help with that? If you give me some more details about what you need I could take a look!

I'd love some help!

Most of the CUDA packages come from binary archives provided by NVIDIA (we call these "redists" because we found them at a URL with "redist" in the path, the presence of a "redistrib_<version>.json" manifest, and the LICENSE for some of them allowing redistribution). We have a generic `buildRedist` function we use to make packages from those binary archives, defined here: https://github.com/NixOS/nixpkgs/blob/9774bb59bd3bb978cf86b38afc70f9c6d5505983/pkgs/development/cuda-modules/buildRedist/default.nix.

Since availability of CUDA packages depends on platform, CUDA version, CUDA capabilities (think the type of GPU), and versions of dependencies, there's a lot of ways things can break (either when trying to patchelf the binary or at runtime). Making matters more complicated, NVIDIA does a fair amount of optimistic binary loading through dlopen calls at runtime, depending on the code path and the environment (e.g., CUDA version, CUDA capability, platform, etc.).

We try to fail early (during evaluation) when possible to avoid very expensive (time, space, and compute) builds that would fail or produce binaries things known to fail. To do that, we have two different attributes set through `passthru` by `buildRedist`: `brokenAssertions` and `platformAssertions`.

`brokenAssertions` is defined here:

https://github.com/NixOS/nixpkgs/blob/9774bb59bd3bb978cf86b38afc70f9c6d5505983/pkgs/development/cuda-modules/buildRedist/default.nix#L388-L425

and `platformAssertions` is defined here:

https://github.com/NixOS/nixpkgs/blob/9774bb59bd3bb978cf86b38afc70f9c6d5505983/pkgs/development/cuda-modules/buildRedist/default.nix#L427-L446

Then, in `meta`, `buildRedist` uses the final copies of those values to set `meta.broken` and `meta.badPlatforms`:

https://github.com/NixOS/nixpkgs/blob/9774bb59bd3bb978cf86b38afc70f9c6d5505983/pkgs/development/cuda-modules/buildRedist/default.nix#L455-L456

The helper functions produce the expected values, additionally printing out failed assertions through `builtins.traceVerbose`: https://github.com/NixOS/nixpkgs/blob/3f96296da66f5ecf3d8106c61281b823949a56c0/pkgs/development/cuda-modules/_cuda/lib/meta.nix.

As an example of how this is used, look at cuDNN, which uses `platformAssertions` to ensure it is only available for supported CUDA capabilities: https://github.com/NixOS/nixpkgs/blob/9774bb59bd3bb978cf86b38afc70f9c6d5505983/pkgs/development/cuda-modules/packages/cudnn.nix#L52-L104

I'd love to see how (or if) the current implementation of the problems RFC would address such a use case.

As an added bonus, I'd love to see the definition for `cudaPackages.backendStdenv` simplified: https://github.com/NixOS/nixpkgs/blob/9774bb59bd3bb978cf86b38afc70f9c6d5505983/pkgs/development/cuda-modules/backendStdenv/default.nix.

Beyond ensuring a compatible version of GCC (patched to use glibc/libstdc++ from the default stdenv) is available for NVCC, it also performs a fair amount of logic in determining the default set of CUDA capabilities for some version of CUDA as well as whether explicitly requested CUDA capabilities are valid for the given CUDA version. It doesn't make sense to attach these through `buildRedist` since it affects all CUDA packages, and causing evaluation of `backendStdenv` to fail also allows us to fail evaluation in the presence of incorrect configurations (since a number of the utilities in `cudaPackages.flags` are derived from `cudaPackages.backendStdenv`).

---

_Originally posted by @infinisil in https://github.com/NixOS/nixpkgs/issues/478539#issuecomment-3828720693_

@ConnorBaker Thanks for the detailed explanation! I've created another draft PR based on the one here to implement a `broken` error kind: https://github.com/tweag/nixpkgs/pull/111

With that, it should be possible for you to do this for assertions:
```nix
meta.problems = optionalAttrs (! assertion) { 
  libBeforeStatic.message = "lib output precedes static output"
} // optionalAttrs (! anotherAssertion) {
  # ...
};
```
We could also consider adding a generic `enable`/`condition`/`assertion` field to problems to make this more ergonomic.

If an assertion is wrong, it causes evaluation to fail with the message displayed, along with info on how specific assertions can be switched to just warn or be entirely ignored.

I believe this would be appropriate for both the current `brokenAssertions` and `platformAssertions`, while not setting any `meta.broken` and `meta.badPlatforms` values. I plan to make a PR switching all of them for you to test, but early feedback is also appreciated :)

_Originally posted by @infinisil in https://github.com/NixOS/nixpkgs/issues/478539#issuecomment-3843426641_

@ConnorBaker Can you check out https://github.com/tweag/nixpkgs/pull/112?

---

_Originally posted by @ConnorBaker in https://github.com/NixOS/nixpkgs/issues/478539#issuecomment-3868483834_

I had a chance to look at tweag#111 and tweag#112 and I like what you've done!

> We could also consider adding a generic enable/condition/assertion field to problems to make this more ergonomic.

I personally would like to see that, or something which aligns the attributes with the NixOS module system assertions/warnings.

In testing out tweag#112, I noticed it seems there's a double newline before "Package problems":
```console
$ NIXPKGS_ALLOW_UNFREE=1 nix eval .#pkgsForCudaArch.sm_61.cudaPackages.cutlass -L --impure --json
error:
       … in the condition of the assert statement
         at /nix/store/yxy9bvxkvijkxpaz9qzap8gsjn4qf5rq-source/lib/customisation.nix:450:9:
          449|       outPath =
          450|         assert condition;
             |         ^
          451|         drv.outPath;

       … while evaluating the attribute 'handled'
         at /nix/store/yxy9bvxkvijkxpaz9qzap8gsjn4qf5rq-source/pkgs/stdenv/generic/check-meta.nix:677:11:
          676|           valid = if isNull problems.error then "warn" else "no";
          677|           handled = handle {
             |           ^
          678|             inherit attrs meta;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘cuda12.8-cutlass-3.9.2’ in /nix/store/yxy9bvxkvijkxpaz9qzap8gsjn4qf5rq-source/pkgs/development/cuda-modules/packages/cutlass.nix:211 has the following problems that must be acknowledged: [ "capabilities" ], refusing to evaluate.


       Package problems:

       - capabilities (kind "broken"): Not all capabilities are >= 7.0 (["6.1"])

       You can use it anyway by ignoring its problems, using one of the
       following methods:

       a) For `nixos-rebuild` you can add "warn" or "ignore" entries to
         `nixpkgs.config.problems.handlers` inside configuration.nix,
         like this:

           {
             nixpkgs.config.problems.handlers = {
               cutlass.capabilities = "warn";
             };
           }

       b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         "warn" or "ignore" to `problems.handlers` in
         ~/.config/nixpkgs/config.nix, like this:

           {
             problems.handlers = {
               cutlass.capabilities = "warn";
             };
           }

       See this page for more details: https://nixos.org/manual/nixpkgs/unstable#sec-problems
```
Is that intentional?

I'm glad to see these impact `meta.available` (which I use in some places to handle different configurations).

What do you imagine the use-case for the `unsupported` kind being and how would you say it differs from `broken`?

---

_Originally posted by @infinisil in https://github.com/NixOS/nixpkgs/issues/478539#issuecomment-3872236307_

> I personally would like to see that, or something which aligns the attributes with the NixOS module system assertions/warnings.

Noted, but probably better in a follow-up PR to keep the scope of this one smaller.

> Is that intentional?

Nope. Really the error format needs some tweaking in general imo, it's too big and contains duplicate info. How about this instead:
```
error: Package ‘a-0’ in /nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-default.nix:18 has problems:
- deprecated: Package is deprecated and replaced by b.
- maintainerless: This package has no declared maintainer, i.e. an empty `meta.maintainers` and `meta.teams` attribute.
- removal: Package will be removed.

See https://nixos.org/manual/nixpkgs/unstable#sec-problems for info. To allow evaluation regardless, use:
- Nixpkgs import: import nixpkgs { config = <below code>; }
- NixOS: nixpkgs.config = <below code>;
- nix-* commands: Put below code in ~/.config/nixpkgs/config.nix

  {
    problems.handlers = {
      a.deprecated = "warn"; # or "ignore"
      a.maintainerless = "warn"; # or "ignore"
      a.removal = "warn"; # or "ignore"
    };
  }
```
> What do you imagine the use-case for the unsupported kind being and how would you say it differs from broken?

That's actually a very good point. These have very different notions:
- Unsupported: Not supposed to work, fix upstream
- Broken: Supposed to work according to upstream, fix the Nix side

We'd want to use both of these for CUDA

---

_Originally posted by @ConnorBaker in https://github.com/NixOS/nixpkgs/issues/478539#issuecomment-3872867531_

Ah, that makes sense. I worry that unsupported may not exactly align with how we'd want to use it for CUDA -- that is, to explain that the user has selected a configuration which will not or cannot work and that there is no upstream fix that would enable it. Does that make sense?
