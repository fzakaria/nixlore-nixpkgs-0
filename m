From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] types: Fix path.check for cleanSourceWith output
Date: Sat, 13 Jul 2019 02:28:59 +0000
Message-ID: <64691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64691
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Advantage of `cleanSourceWith` is that it composes without copying intermediate output to the store.  Currently using `path.check` breaks this.  Consider:
```nix
let cleanedSource1 = cleanSourceWith { src = ./.; filter = filter1; };
in
  assert (path.check cleanedSource1);
  cleanSourceWith { src = cleanedSource1; filter = filter2; }
```
Currently this will copy all the files that pass filter1 to the store in order to check that the resulting path starts with "/".

Luckily `cleanSourceWith` exposes a `origSrc` property that we can check.

###### Motivation for this change

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [ ] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nix-review --run "nix-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [ ] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/64691
base-commit: ad6ba90bdd74939b49d4b666772a0f1cb9aed46e
