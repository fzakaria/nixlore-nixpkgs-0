From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] heroic{,-unwrapped}: modernize, add tests, cleanup
Date: Sun, 08 Nov 2026 02:46:15 +0000
Message-ID: <584805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584805
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Modernize to current nixpkgs standards
- Add tests, patch one test
- Some Electron changes. (**Important**: See note in LLM disclosure)
- Fix `vulkan-helper` lookup for aarch64
- Drop `disable-gpu-compositing`. In my tests there was no impact or difference, so might as well drop it.
- Remove hardcoding `NIXOS_OZONE_WL`
- Add external tools to the FHS, mostly for winetricks
- Add more options to the FHS
- Put certain steps in more appropriate phases (like icon installs)
- Reformat with `pedantix`

Some future work I want to do is get a good update script we can run each time Heroic bumps and it handles all the dependencies. And it would be nice to get Darwin support added.

# LLM Disclosure

Should be readily apparent, but I used an LLM for the changes here. I felt like we had a lot of tech debt with the Heroic package. This is the result. We ... still have tech debt, but I think it's more manageable. That said, I am not an Electron expert and I can't speak 100% on if these changes are efficient or optimized for the package. In my testing, everything works as expected. I had Claude Code put in verbose commit descriptions and the required trailers. Please let me know if these are not desired changes.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/584805
base-commit: e27cdd16d89a55dc41c5e31ee5270290e8acc26c
