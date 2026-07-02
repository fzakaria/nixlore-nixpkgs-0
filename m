From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pkgs/nixos-render-docs: replace inline tocs with collapsible sidebar
Date: Thu, 02 Jul 2026 13:51:04 +0000
Message-ID: <537810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537810
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sidebar itself  was introduced in https://github.com/NixOS/nixpkgs/pull/532914. However nixos-render-docs still renders inline TOC's

Problem: Large inlined tables of contents disconnect headings from body text.
Users are required to scroll down sometimes multiple page lengths to reach the first prose sentence.

This PR decouples heading levels from include type (part,chapter,part etc.) structure of the sidebar is solely derived from the include type for now. And can be changed to a meta file later.

Technically we could also break the changes into some smaller PRs.
Though it very hard to not break mobile users when changing navigation concepts.

Initially my intent was to decouple the heading rendering logic from the include type classes.
This seemed like a quick win and now its improving two coupled things once.

sidebar now uses proper ol-, li-, span-, a-tags
definition tables are not ideal for navigation and accessibility

breaking change:
--toc-depth, --chunk-toc-depth, --section-toc-depth is now collapsed into --sidebar-depth

cc @MattSturgeon not sure how nixvim uses nrd. need to check.
Do you rely on any of these?
also cc @philiptaron who introduced the `--chunk-toc-depth, --section-toc-depth` params.

This PR greatly simplifies the dynamic heading logic. It seems this was a historic relict from doc-book era.
Not sure if anyone depends on it. This shifts the heading levels a bit, but notice that

Structure is comunicated via the sidebar and size of the headings, which does not change in substance.
I needed to convert two headings in `beam.md` because they'd go past the h6 boundary when rendered. (Pretty sure this was also a silent problem before)

I'll attach screenshots of the new navigation below.

Desktop:

https://github.com/user-attachments/assets/ae568db4-1321-4e80-a022-a754d52b6ba4

Mobile:

Note: mobile navigation is currently subideal.

~~Two fixes would make this round:~~ (Implemented because mobile navigation breaks)
- Drawer
- Close some items of the tree by default. Either:
  - meta-file that describes which sections are open/closed by default.
  - Close at a certain level
  - Personally leaning towards all closed by default, meta file says which one are open.

Implemented these. Otherwise mobile view doesnt work.

https://github.com/user-attachments/assets/54177393-eef7-4201-92d4-950cf37f9be5

Menu Button opens the menu. (Used popover API available since 2023, relatively new, but works without any JS)

https://github.com/user-attachments/assets/d03f1071-d0c2-423a-8c24-f8f8e3d6a9a6

## Things done

- Built on platform:
  - [x] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/537810
base-commit: e55282381577d63a400d141d70b284b6dd3f61e7
