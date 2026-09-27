From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] azure-functions-core-tools: 4.8.0 -> 4.15.1, add updateScript and tests
Date: Sun, 27 Sep 2026 12:48:06 +0000
Message-ID: <567478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567478
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bump the package version, and also add an update script so that future updates are automated.

The update script contains special logic to manage updating the non-dotnet templates, which
are fetched from a separate Azure CDN. The template version is encoded in one of the `.target` MSBuild files,
so we read it from there after the default `nix-update-script` bumps the main package source.

Additional issues I found and fixed:
- I noticed that some .NET 10 sdk-specific packages made their way to `deps.json`, and CLI usage was a bit difficult due to `useDotnetFromEnv`, so I fixed that.
- Removed `go` build input, since [upstream changed to not require it](https://github.com/Azure/azure-functions-core-tools/commit/a4a801e039e67d72701c07206f4bbc0e983c11ed)
- Added missing .NET template packages, fixing `func init` for `dotnet` and `dotnet-isolated` runtimes

Still todo:
- [ ] Missing `inproc6`/`inproc8` binaries for legacy dotnet runtime
- [ ] Python functions doesn't start - vendored binaries from upstream don't run in NixOS

Closes #561831
Closes #317497
Closes #309669 - since [the upstream change](https://github.com/Azure/azure-functions-core-tools/commit/e1fa8163173897124dcd767b0b3804ef9a4e6325) it works properly with the default attributes

AI policy: Claude Opus 5.5 was used as a "chat helper" only, helping with research and code review. No AI-generated code landed in the final PR.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [x] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/567478
base-commit: d1b87da7fcf15f2fee0e6cb94dee562ebb767b67
