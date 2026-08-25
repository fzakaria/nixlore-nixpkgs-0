From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] prettier{,-unwrapped}: split into unwrapped package and wrapper
Date: Tue, 25 Aug 2026 03:15:04 +0000
Message-ID: <556296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556296
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Split the original `prettier` package to `prettier-unwrapped` and the new wrapper `prettier`. Previously the `prettier` package supports configuring plugins to use via `override { plugins = [ ... ]; }`, but it requires rebuilding the entire package. Although it is relatively cheap to build a node.js package, the overhead is not that small to neglect.

I've tested the wrapper with the following commands:
```bash
starryreverie@superposition (split-prettier) ~/u/d/nixpkgs (11:11)
> nix-build --expr "let pkgs = (import ./. { }); in pkgs.prettier.override { plugins = [ pkgs.prettier-plugin-tailwindcss ]; }"
/nix/store/d9gj4qaipff7az8w8zkj17xp2jxf09kb-prettier-3.8.3
starryreverie@superposition (split-prettier) ~/u/d/nixpkgs (11:11)
> cat /tmp/prettier-plugin-tailwindcss/MyButton.jsx
function MyButton({ children }) {
  return (
    <button class="bg-blue-500 py-2 px-4 text-base text-white rounded">
      {children}
    </button>
  );
}
starryreverie@superposition (split-prettier) ~/u/d/nixpkgs (11:12)
> ./result/bin/prettier /tmp/prettier-plugin-tailwindcss/MyButton.jsx
function MyButton({ children }) {
  return (
    <button class="rounded bg-blue-500 px-4 py-2 text-base text-white">
      {children}
    </button>
  );
}
```
## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/556296
base-commit: 599068020ff4599e1332e5f10eb35de1286267f7
