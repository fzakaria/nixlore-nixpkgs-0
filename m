From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/drupal: refactor sites dir interface
Date: Sat, 04 Apr 2026 14:46:50 +0000
Message-ID: <506644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506644
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `/sites` directory in Drupal is made up of nothing but variable content. Some of it is public, some of it is private. None of it plays nice with `/nix/store`. This is why we've traditionally had to lean on a directory in `/var` to manage this part of Drupal. The `/sites` direcotry hosts per-site configuration, development configs, yml files used for controlling site services, content configuration (if the config sync directory isn't set to something else). and all of the user file uploads. All of this content needs to exist and be writable by the webserver at install time (not package build time) and afterward at run time, or else the site just doesn't work.

It is a complicated place. And it's also been a pain to try and manage in a nix-forward way.

This PR is an attempt at making that interface easier to manage. It makes site installation and management more predictable, modular, and easier to customize.

It also fixes some bugs related to the '/sites' dir,  makes file management easier, makes installing custom Drupal distributions possible, expands the optionset for the Drupal service, and adds a little extra guidance for configuring your Drupal site.

## Changes

 - Changed the build process for the service module.

The provided Drupal package now gets cut up into a few separate derivations at build time and glued back together at run time. The key advantage of this strategy is that the /sites directory, which contains variable content, can now be regularly copied down into a user writeable space and symlinked, as a full directory, back up to the package. Drupal is pretty picky about the structure of this directory, and it takes great pains to make sure it is built properly before allowing you to install. Drupal doesn't like when any of these files are messed up or in the wrong place,  but it does follow symlinks, so this technique works better than telling the webserver to patch it all together on behalf of the app and risk messing up the mixed public/private concerns in this all-important directory.

 - Made it so the `/sites/defualt/fies` directory can exist outside of `/sites`

This module provides an option for putting the public files directory anywhere you want, but in past iterations, Drupal would throw a fit unless it could find its files inside of the `/sites/default/files` directory. So this PR fixes that with a combination of symlinking in user space, and a few new webserver rules that tell nginx and caddy to look in a specific location when searching for public files.

 - Added a new `webRoot` option.

The Drupal package in nixpkgs comes directly from the Drupal core git repo. It is a working project in its own right, but most users aren't forking or cloning this repo to make a new Drupal website. Instead, they're using composer, which installs Drupal inside of a public webroot, usually `/web`, but sometimes also `/public` or `/static` or some such. I've added an option that allows users to set the name of this directory. Having this also helps with a lot of the filesystem manipulation that takes place in the service module. In effect, it makes installing custom Drupal distros possible without a bunch of black magic.

 - Miscellany and maintaience
I added a htaccess file for the private files directory which protects it from arbitrary PHP execution. This is a long standing convention in Drupal, and something the site asks you to do when using a private files directory. This just makes that process automated.

There is also some expanded option definitions to make it clear how Drupal uses some of the directories set by the service module, and how you, the user, should be thinking about them.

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
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [x] Module update: when the change is significant.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/506644
base-commit: d9673dc9c0682fe350da00c259243fb00ff3a9ac
