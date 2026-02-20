From: "neelamber-mishra" <neelamber-mishra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] Shuffledns: added massdns as a runtime dependency
Date: Fri, 20 Feb 2026 01:46:47 +0000
Message-ID: <492327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492327
X-GitHub-Login: neelamber-mishra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Things done
Fixed issue #492190
added massdns as a runtime dependency

##earlier result
    $ echo example.com | shuffledns -d example.com -mode resolve -r /tmp/resolver.txt

           __        ________        __
      ___ / /  __ __/ _/ _/ /__  ___/ /__ ___
     (_-</ _ \/ // / _/ _/ / -_)/ _  / _ \(_-<
    /___/_//_/\_,_/_//_//_/\__/ \_,_/_//_/___/

		    projectdiscovery.io

    [INF] Current shuffledns version v1.2.1 (latest)
    [FTL] Could not create runner: could not find massdns binary

## current result
    $ echo example.com | shuffledns -d example.com -mode resolve -r /tmp/resolver.txt

           __        ________        __
      ___ / /  __ __/ _/ _/ /__  ___/ /__ ___
     (_-</ _ \/ // / _/ _/ / -_)/ _  / _ \(_-<
    /___/_//_/\_,_/_//_//_/\__/ \_,_/_//_/___/

		    projectdiscovery.io

    [INF] Current shuffledns version v1.2.1 (latest)
    [INF] Processing subdomains from stdin with streaming
    [INF] Processing chunk 1 (1 subdomains, total: 1)
    [INF] Chunk 1 massdns execution took 320.98647ms
    [INF] Chunk 1 parsing completed in 300.686µs
    [INF] Chunk 1 completed in 321.459192ms
    [INF] Total subdomains processed: 1
    [INF] Started removing wildcards records
    [INF] Wildcard removal completed in 46.115µs
    [INF] Finished enumeration, started writing output
    example.com
    [INF] Total resolved: 1
    [INF] Output written in 63.166µs
    [INF] Finished resolving.

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/492327
base-commit: c16319c6bae2c93b8e90108790014a4753e2dee3
