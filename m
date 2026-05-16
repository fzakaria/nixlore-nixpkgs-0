From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llama-cpp: Use runtime instruction dispatch for massive speedups
Date: Sat, 16 May 2026 17:59:20 +0000
Message-ID: <518204.c4467687104@nixpkgs.nixlore.dev>
In-Reply-To: <518204@nixpkgs.nixlore.dev>
References: <518204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518204#issuecomment-4467687104
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> in fact I've started looking into issues exactly like this if you've got any ideas on how to rectify them: #518404 [ggml-org/llama.cpp#22872](https://github.com/ggml-org/llama.cpp/issues/22872)

I read these in detail now.

What @SigmaSquadron and @booxter say is correct: It is not possible for nixpkgs to pull `.nix` files from other repos.

That would be IFD ([import from derivation](https://nix.dev/manual/nix/2.23/language/import-from-derivation)), which has various drawbacks that `nix`-the-tool allows but are forbidden in `nixpkgs`. A useful writeup of the rationales is https://nixcademy.com/posts/what-is-ifd-ups-and-downs/. Most importantly, for nixpkgs, it must be possible that having just a nixpkgs checkout, you can evaluate all packages to `.drv` files completely without internet access. This is what forbids nix files to be fetched from upstream repos, and why they must be in `nixpkgs` itself.

IFD is not automatically bad in general. The forbidding of IFD makes sense for a project like `nixpkgs`, but other projects using nix may consider it totally fine. For example, in our build systems for Haskell software, we use `callCabal2Nix`, which allows us to generate `.nix` expressions on the fly for pinned Haskell packages. This has a couple drawbacks (loss of `N packages will be built` `nix` output, as Nix can no longer compute ahead of time what packages need building, potential irreproducibility should the Haskell package version repository Hackage get compromised or for other reasons break its contract to never serve different contents for the same pinned versions), but it is convenient because it solves the problem you point out which is having to duplicate `.nix` files upstream and downstream.

Thus, for example, it might be OK for upstream `llama.cpp`'s CI to build things with IFD pulling things from nixpkgs, even when the other direction cannot do that.

My suspicion on what is easiest:

* Continue to treat the `.nix` files in the `nixpkgs` and `llama.cpp` repos completely separately.
  * It expect it to not happen in practice that these two reliably have equal contents. Already because nixpkgs may package older versions of `llama.cpp` than the latest one, and because any nixpkgs contributor may make treewide changes that also affect this specific `.nix` file.
  * Equally, `llama.cpp` maintainers may want their `.nix` files to support stuff that is nonsensical for nixpkgs.
    * For example, they might want to configure an extremely fast-building build that builds only for 1 architecture (e.g. the one their CI machines have), and perhaps use `-DGGML_NATIVE=ON` (which breaks reproducibility but might be convenient for their CI).
    * Development tooling, e.g. to provide useful `nix-shell`s that also have debugging tools in.
  * So perhaps the upstream `.nix` file could just be maintained in a way so that it is syntactically easy to copy over any new flags into nixpkgs.
* For the purpose of having upstream `llama.cpp` use nix to:
  * Provide its contributors an easy build environment:
    * Pin nixpkgs to the current latest stable NixOS release (e.g. `nixos-25.11`), use the project's `.nix` file for dependencies.
  * Ensure upstream does not break nixpkgs:
    * Add a CI test that uses the derivation from `nixos-unstable` and `nixos-25.11`, and just overrides `src`, to check if nixpkgs changes will break `llama.cpp`, and or `llama.cpp` changes will make problems with upstream nixpkgs.
      I think for this it is still best if CI pins nixpkgs, and then some automatic process updates the pin and points out problems, similar to how `@r-ryantm` does it in nixpkgs.
      That might be a bit of an effort to set up though, I don't know if there's convenient tooling for it.
      And `llama.cpp` might find it annoying to be pinged when nixpkgs changes things.
* To prevent things accidentally breaking, I can also very much recommend to use _NixOS VM tests_. Both in nixpkgs and upstream.
  This can be useful for the upstream project because if a user can repro a problem in a NixOS VM test, anybody can repro it.
  * I am currently working on an inverse of that, using `llama-cpp` in VM tests to check whether screenshots of graphical programs render correctly.
    As part of that, I also found how to make `llama-cpp` deterministic on CPUs, which is very useful for reproing:
    https://discourse.nixos.org/t/llm-vlm-for-nixos-vm-test-screenshot-analysis/77487/7
