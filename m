From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] llm-wiki: init at 0.4.10 [LLM-assisted contribution]
Date: Sun, 17 May 2026 19:43:55 +0000
Message-ID: <521355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521355
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# DISCLOSURE: THE COMMITS IN THIS PR WERE CREATED WITH LLM-ASSISTANCE.

I did _not_ use any LLM whatsoever to write this PR description.
I have carefully reviewed the LLM output and understand what the new package is doing, and have done my best to make sure it's high-quality.
This includes having looked up things that weren't clear to me, and where necessary improved them and/or left comment(s) to clear up _why_ things are being done.
I have (also using AI) looked up similar packages and existing conventions in this repo to determine the solutions and styles that are most idiomatic in nixpkgs.
I have done this just like I would have if I had written the code myself, or when doing a code review.

Please let me know if I missed something.
I am interested in learning, but this is the first new package I contribute to nixpkgs (I have contributed package updates etc. before), so I might have gotten something wrong.

I fully intend to take responsibility for this new package, and I don't intend to simply pass off reviewer feedback to an LLM or anything like that.

That said, let's move on to actual content of this PR.

## Things done

This PR adds a new package, `llm-wiki`, which packages https://github.com/nashsu/llm_wiki, (mostly) building it from source.

I say "mostly" because the tool originally vendors a binary version of `pdfium`, which the package replaces with nixpkgs' `pdfium-binary`, but that is still a binary package (afaiu). That is the only binary part of the build (to the best of my knowledge).

I have only built this on x86_64-linux, but have made sure that it evals on all platforms the tool claims to support and that `cargo-tauri.hook` also supports.

This PR also adds myself to maintainer-list.nix, since I wasn't on it before.
The commit adding me to that is ordered _before_ (older-than) the commit introducing the new package.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
    - Building the package ran the app's own Rust-/Tauri-based tests
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
    - I did not think this change requires release notes, but please let me know if I should include them.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

Since this an LLM-_assisted_ contribution, I looked for guidance/policy around that, and found #514587. Following that (even though it's not yet merged, I thought it best to follow it nevertheless), I added the appropriate `Assisted-by:` git trailers, and am including the new checkbox that the PR suggests as well:
- [x] Follows the [automation/AI policy](https://github.com/emilazy/nixpkgs/blob/e0962eb971d9d404dcc76c9d7875b366df969113/CONTRIBUTING.md).

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/521355
base-commit: 543924e2ff63163cdc2b58b9f8dc22c8bb4afeee
