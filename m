From: "waltmck" <waltmck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iwd: add patchset to fix exploitable memory-safety bugs
Date: Wed, 16 Sep 2026 22:25:53 +0000
Message-ID: <564040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564040
X-GitHub-Login: waltmck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

47 days ago, [this blog post](https://abhinavagarwal07.github.io/posts/iwd-rrm-stack-overflow/) was published containing PoCs exploiting several memory safety bugs in IWD. Mostly these just were able to cause the daemon to crash, but notably on ARM32 they were able to get full remote code execution. Since there is no semantic compiler guarantee preventing remote code execution, any compiler version bump may introduce an RCE even on a `nixpkgs`-supported platform.

The reporter claimed to have disclosed this to the IWD maintainers in May, but there has been zero activity on the IWD repo since March of this year. I reached out to the IWD maintainers, and James Prestwood (a former Intel employee and frequent IWD contributor) got back to me saying:

> I'm working with Marcel/Denis to get maintainer rights. Denis isn't going to be able to get to reviews any time soon. I've been reviewing as I have time, but don't have rights on the repo to push anything.

Alongside the PoCs, the reporter also published patches to IWD which he claims fix the memory safety issues. I asked James about these, and he confirmed:

> I've reviewed [the patches from the blog post] and afaict they look fine and shouldn't cause any regressions.

So it looks like IWD is effectively unmaintained (in that everybody with commit access to their repo is MIA), but these patches are approved by the closest thing to an active maintainer. Since IWD is still in widespread use, I think that the responsible thing to do is add these patches to protect our users. In the alternative, we should mark IWD as insecure.

## Things done

I've added the patches provided by the reporter and approved by James Prestwood to IWD.

- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [ ] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564040
base-commit: d582c829955beb9dc062d2f52acee0e9d0e9db9e
