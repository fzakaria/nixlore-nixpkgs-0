From: "mrcjkb" <mrcjkb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] nixosModules.openems: init at 2026.5.0
Date: Thu, 28 May 2026 17:42:59 +0000
Message-ID: <525265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525265
X-GitHub-Login: mrcjkb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ners and I have been playing around with packaging [OpenEMS](https://openems.io/) ("Open Energy Management System") [[GitHub repo](https://github.com/OpenEMS/openems)] and deploying it as a NixOS module.

Since OpenEMS is quite cumbersome to deploy without Nix, I figured it could be useful to contribute our work to nixpkgs.

This PR adds:

- Packages:
  - `openems-edge`
  - `openems-backend`
  - `openems-ui`
- NixOS module: `services.openems.{edge,backend,ui}`
- NixOS test for the edge and backend.
  The UI requires JavaScript, so we haven't put any effort into test automation for it yet.
  We've only tested it manually using `nixos-shell`.
- Some documentation.

Disclaimer: I used an LLM for the following tasks:

- Troubleshooting the NixOS test (finding the right curl commands to configure the edge-backend connection at runtime).
- Tweaking the `openems.md` documentation (wrote it myself, then fed it to an LLM for initial feedback).

Note: There exists another `openems` ("Open Electromagnetic Field Solver") package.
The names of the packages I've added don't clash, but it might be worth adding a prefix to avoid confusion. I'm open to suggestions.

It's been a while since I've packaged a NixOS module, and I'm not up-to-date on the conventions, so please roast my PR :sweat_smile:

I haven't added release notes yet, because I expect change requests and want to avoid having to resolve conflicts until we're ready to merge.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] [NixOS tests] in [nixos/tests].
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/525265
base-commit: 69964c6d1d08bd96fbb97c98e1e7fa9cce0a6d85
