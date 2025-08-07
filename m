From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/drupal: database config doesn't map to anything meaningful
Date: Thu, 07 Aug 2025 20:48:17 +0000
Message-ID: <431839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431839
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Motivation

The [service module](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/drupal.nix) for Drupal provides a configuration interface for the MySQL database. Some of these config options, including `database.createLocally` and `database.user` are used in the build process, but the rest of them don't do anything.

This is a holdover from how the module was built, the vast majority of it being adapted from the existing [Wordpress service](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/web-apps/wordpress.nix).

In an ideal world, we could just manage all of the database settings from a nix config interface. This would require re-writing the config so users could target a specific multisite and database (ex. `$databases['default']['default'] ...`).

## Proposed Solution

Ideally, it would be good for the database settings to get mapped into the `$databases` array in `settings.php` (or a file that `settings.php` loads), and the user can skip the database configuration step in the Drupal installer.

## Complications

The actual nitty-gritty of this is more complicated than it would appear.

In the profiles that come with Drupal core, the `$databases` variable gets written into the `settings.php` for you, even if you have already defined it in another file or even `settings.php` itself.

In my testing, I modified the nix config interface so that the `$database` variable is managed by nix, and even though the variable is properly formatted, Drupal still prefers to write the variable itself. This is annoying, but not, ultimately, a deal breaker. 

As an admin, you can just drop into `settings.php` after install and delete the extraneous `$databases` variable, but that sort of feels like a UX problem we can solve with nix.

## Options

As I see it, we have a few possible paths forward.

1. Delete the unused `cfg.database` options in nix. This reduces the interface down to only what attributes we actually use.
2. Create a Drupal profile on `git.drupalcode.org` for use with NixOS that skips the database install step if the `$database` variable is properly configured, among other things (if needed)*
3. Do nothing, and let admins sort it out at install time.
4. fix the issue upstream
5. use a non-interactive install script ([this page](https://www.drupal.org/forum/support/installing-drupal/2012-08-15/non-interactive-install) has some decent guidance for doing this)
6. ... something else

### Footnote on option 2
*This second option contains quite a bit of complexity. We would need to...
 - [ ] Refactor the configuration interface so we could target multisites and primary/auxiliary databases
 - [ ] Create a `profiles` directory in the state dir and a matching config option so users can manage Drupal profiles with nix.
 - [ ] Create a new NixOS profile for Drupal that skips the database install step
 - [ ]  Somehow, get the new profile cloned into the nix package as a dependency at build time. Can we do this with `buildComposerProject2`?

@drupol

---
GitHub: https://github.com/NixOS/nixpkgs/issues/431839
