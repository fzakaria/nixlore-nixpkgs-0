From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amazon-image: improve metadata fetch script resilience
Date: Mon, 29 Sep 2025 18:41:54 +0000
Message-ID: <447266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447266
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm attempting to fix an issue where fetching metadata fails, but the script completes successfully and then fetching is never done. This leaves the instance in a partially provisioned state.

Note this log where it outputs that we failed to fetch a token, but continues on anyway. This is now a fatal error and systemd will restart the service.

Before:
```
Sep 26 18:54:04 nixos systemd[1]: Starting fetch-ec2-metadata.service...
Sep 26 18:54:04 nixos fetch-ec2-metadata-start[942]: (attempt 1/3) getting an EC2 instance metadata service v2 token...
Sep 26 18:54:05 nixos fetch-ec2-metadata-start[946]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Could not connect to server
Sep 26 18:54:05 nixos fetch-ec2-metadata-start[942]: failed to fetch an IMDS2v token.
Sep 26 18:54:05 nixos fetch-ec2-metadata-start[942]: (attempt 1/10) validating the EC2 instance metadata service v2 token...
Sep 26 18:54:05 nixos fetch-ec2-metadata-start[948]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Could not connect to server
Sep 26 18:54:05 nixos fetch-ec2-metadata-start[942]: getting EC2 instance metadata...
Sep 26 18:54:05 nixos fetch-ec2-metadata-start[949]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Could not connect to server
Sep 26 18:54:05 nixos fetch-ec2-metadata-start[951]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Could not connect to server
Sep 26 18:54:05 nixos fetch-ec2-metadata-start[952]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Could not connect to server
Sep 26 18:54:05 nixos fetch-ec2-metadata-start[953]: curl: (7) Failed to connect to 169.254.169.254 port 80 after 0 ms: Could not connect to server
Sep 26 18:54:05 nixos systemd[1]: fetch-ec2-metadata.service: Deactivated successfully.
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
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

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/447266
base-commit: 2057887185ac2e128435c909e9dc2c5570d5aa61
