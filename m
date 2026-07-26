From: "jaredmontoya" <jaredmontoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] llama-swap: define cache directories
Date: Sun, 26 Jul 2026 11:45:26 +0000
Message-ID: <545924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545924
X-GitHub-Login: jaredmontoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
There is something we both missed, if llama-cpp module is not enabled the entire service is undefined and it's values can't be referenced and this results in an undefined error if useLlamaCppCacheDir is true. Fortunately lazy evaluation means that people won't experience issues if they don't try to enable the new option. This means that this option is essentially dead on arrival with nobody relying on it as just setting it will not let you evaluate so in this unique circumstance there also shouldn't be any problem just removing it if we decide that it's not worth it having it.

My end goal is making something that fills the same niche as `services.ollama.loadModels` but in `llama-swap` in #541069 .
Having an option to share llama-cpp cache and llama-swap cache is good to ease migration for people using `llama-cpp` already but it is possible to also manually migrate files so it's not really essential. The primary reason for having it at the moment is because per https://github.com/NixOS/nixpkgs/pull/541069#pullrequestreview-4686582256 I have to implement the `loadModels` part either in `llama-cpp` module or as a completely separate module. If this requirement is dropped the need for `useLlamaCppCache` isn't so strict.

If we embrace the `llama-swap` cache directory as it's own independent thing we can point `LLAMA_CACHE` to the directory that llama-cpp would write to under a normal user which is `/var/cache/llama-swap/huggingface/hub` if we assume `/var/cache/llama-swap` is our equivalent of `XDG_CACHE_HOME`. This will avoid mixture of cache data with other possible llama-swap backends. Of course if one needs to do this the variables can still be overridden with `lib.mkForce`.
I think doing it like that would probably be better In the end for all backends.

Regarding my `loadModels` goal, I think to truly replicate the ollama experience of having models immediately available but updating in the background one has to work with `llama-swap` and maybe even `llama-cpp` upstreams so I will explore that path instead because NixOS scripts despite coming close just don't cut it.

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/545924
base-commit: a9c6e2e9bb16d450a2ee246d071df3c37d93d3bd
