From: "Zocker1999NET" <Zocker1999NET@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Module System: making class more prevalent in submodule definitions
Date: Sat, 27 Jun 2026 18:04:41 +0000
Message-ID: <536086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536086
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

TL;DR: While implementing #536060, I suggest making the concept **class** more prevalent. Because as of now all `lib.types.submodule` do not have a **class** assigned, and IMO this is the case because the documentation does not currently mention it at all. And also because there is no shortcut solution like `lib.types.submodule… <class> <module>` available.

## Reasoning

IMO most configuration definitions should have a class configured. Because then by setting `_class` on module, importing then into the wrong configuration will provide great human-readable errors.

IMO smaller **record** type (see #334680 / #536060) do not really need to set a class, because those are neither supposed or producing the need of being extended. But larger `submodule` constructions which contain "programming", are rather large (= a lot of option definitions), or are otherwise producing the need for extensibility should have a class set.

Providing developers to rely on `_class` matching provides a way to clearly mark in what configurations a module is intended to be used, making it easier to split large module files apart into smaller files, improving code readability.

## Examples

… where `class` is not set despite that the submodule / subconfiguration is so complex to require a split into multiple files. In some cases already being extended by modules.

* NixOS [`containers.*`](https://github.com/NixOS/nixpkgs/blob/dc34ddb2169de11221af038338f9ed6c840e155e/nixos/modules/virtualisation/nixos-containers.nix#L577)
* NixOS [`fileSystems.*`](https://github.com/NixOS/nixpkgs/blob/4062d36ebeae843c750011eef6b61ec9a9dbc9a9/nixos/modules/tasks/filesystems.nix#L348)
  * being extended by [overlayfs.nix](https://github.com/NixOS/nixpkgs/blob/4062d36ebeae843c750011eef6b61ec9a9dbc9a9/nixos/modules/tasks/filesystems/overlayfs.nix)
* Home-Manager [`programs.vscode.profiles.*`](https://github.com/nix-community/home-manager/blob/8d8a6cc50ddc60748791a14ee1163c865ec57635/modules/programs/vscode/mkVscodeModule.nix#L86)

## Needed Standardization

Making `class` more prevalent rises the question: what values should be used? **This is the main point needing discussion.** Those points should e.g. be provided (or linked to) in the NixOS manual (and later modules manual).

I feel the following are must haves:
* providing a canonical list of "established" class values ([`nixos`](https://github.com/NixOS/nixpkgs/blob/8c14fa3ccacddaec887134e523083b63c8ea57ac/nixos/lib/eval-cacheable-options.nix#L37), [`nixosTest`](https://github.com/NixOS/nixpkgs/blob/8c14fa3ccacddaec887134e523083b63c8ea57ac/nixos/lib/testing/default.nix#L8), [`homeManager`](https://github.com/nix-community/home-manager/blob/8d8a6cc50ddc60748791a14ee1163c865ec57635/modules/default.nix#L32)?, [`flake`](https://github.com/hercules-ci/flake-parts/blob/f7c1a2d347e4c52d5fb8d10cb4d94b5884e546fb/lib.nix#L145)?) in the manual / wiki / …
* making clear that "class" values are technically used as opaque values, i.e. the value is never further inspected or parsed in "productive" code, e.g. `nixos/container`-modules are not necessarily accepted in `nixos`-configurations or vice versa.

Further I considered that some rules would be good to have (not enforced, but encouraged):
* provide a rule for "subconfigurations", e.g. appending with `/`, e.g. `nixos/container`, `nixos/fileSystem`, `homeManager/vscodeProfile`, …)
  * (which only make sense if those are limited to their 'super class')
* provide a rule to ensure uniqueness, e.g. prefixed with reversed domain notation, e.g. `org.nixos`, `parts.flake`, …

## Proposed Changes

* providing an alias `lib.types.submoduleOf <class> <module>` making it easier to define class (name irrelevant)
  * e.g. `submoduleOf = class: modules: submoduleWith { inherit class modules; … }`
* adding the final standardization to the NixOS manual (or Module System manual)

## What this issue is *not*

* actually requiring all submodule definitions to set a class
  * I only want that developers are encouraged to set one.
* adding `class =` & `_class =` attributes to modules in nixpkgs / … at a large scale
  * This could be discussed elsewhere.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/536086
