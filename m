From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] pkgs/nixos-render-docs: introduce sidebar navigation
Date: Thu, 18 Jun 2026 08:06:16 +0000
Message-ID: <532914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532914
X-GitHub-Login: hsjobeki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in our last [documentation team meeting](https://discourse.nixos.org/t/2026-06-10-documentation-team-meeting-notes/78195)

Things changed:

- slight structural change of the rendered toc
- added little css that adds a sidebar
- mobile

Not done yet:

- anchor following (needs a javascript intersectionObserver) -> next pr if desired.

-> Which of them should be done within this PR, which can be done in a follow up?

Noteworthy

-  Current css rules match elements by html structure. If we want more sophisticated custom components (dropdowns/search/tree-views/tabs etc. this will get very painful and breakages will be silent)

Desktop (> 768px)
https://github.com/user-attachments/assets/4fbc1bc8-2b80-428d-b0e7-44d203e2f4ed

Mobile (<= 768px )

https://github.com/user-attachments/assets/476bc428-fee5-4f46-857e-c04f546a0820

#### New (schematic) html structure:

Introduces new `nav` and  `main` tags which are individually scrollable.

- scroll content
- scroll sidebar
```html
<head>
   <meta>
   ...
   <link>
</head>

<body>
nav_html,
  <nav class="toc-sidebar">{sidebar}</nav> 
  <main class="content">
    ... manual content
  </main>
</body>
```
## Things done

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
GitHub: https://github.com/NixOS/nixpkgs/pull/532914
base-commit: 746b8efb34046d34c265626788832b76b7699067
