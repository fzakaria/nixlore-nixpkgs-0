From: "Necoro" <Necoro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] unpaper: Depend on a barebone version of ffmpeg to reduce closure size
Date: Mon, 09 Feb 2026 14:07:07 +0000
Message-ID: <488736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488736
X-GitHub-Login: Necoro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unpaper depends on ffmpeg for writing and reading image data. Even the `ffmpeg-headless` build pulls in ridiculous amounts of dependencies, especially when unpaper is just a dependency for paperless-ngx you want to install on a server.

For this reason, I changed unpaper to use a barebone version of ffmpeg with next to everything disabled. This brings down closure size from ~290 MiB to ~55 MiB.

The new closure info:
```
% nix path-info --recursive --closure-size --size --human-readable ./result
/nix/store/pkphs076yz5ajnqczzj0588n6miph269-libunistring-1.4.1        	   2.0 MiB	   2.0 MiB
/nix/store/d0d9wqmw5saaynfvmszsda3dmh5q82z8-libidn2-2.3.8             	 359.6 KiB	   2.3 MiB
/nix/store/kbijm6lc9va8xann3cfyam0vczzmwkxj-xgcc-15.2.0-libgcc        	 193.1 KiB	 193.1 KiB
/nix/store/wb6rhpznjfczwlwx23zmdrrw74bayxw4-glibc-2.42-47             	  29.0 MiB	  31.5 MiB
/nix/store/59k463mhfy0i74i6w7d9jabd2rzand2v-xz-5.8.2                  	 837.8 KiB	  32.3 MiB
/nix/store/bhz2i66mwm3vdyslixazss6a46h48ib5-bzip2-1.0.8               	  86.9 KiB	  31.6 MiB
/nix/store/ri9paa3mri4kqakljak8ldvbcp7lpmif-zlib-1.3.1                	 129.2 KiB	  31.6 MiB
/nix/store/v3ahm7rrydchn62hw1960mm0fpxzs4n7-ffmpeg-headless-8.0.1-data	 245.0 KiB	 245.0 KiB
/nix/store/d05rdawdd8iw588lq6v78i164w1z2n4l-ffmpeg-headless-8.0.1-lib 	  22.9 MiB	  55.7 MiB
/nix/store/w76xnyqkgflnbk6cwd5c3k9x7q7dvqs4-unpaper-7.0.0             	  89.7 KiB	  55.7 MiB
```
But I completely understand, when this change feels "icky" and should not be incorporated. It's a suggestion :)

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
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
GitHub: https://github.com/NixOS/nixpkgs/pull/488736
base-commit: c77b2599e7d1055eeddaada27a02a94a7831e71d
