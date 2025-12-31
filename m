From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildComposerProject2: nondeterministic output when doing github fallback
Date: Wed, 31 Dec 2025 02:10:26 +0000
Message-ID: <475465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/475465
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

I'm running off master commit 5830d8dfe6ae79365987d78bda3dd4152c271d8b

### Describe the bug

I'm running into a different vendor hash when curl fails and a git clone is used when generating the vendored dependencies.

### Steps to reproduce

I'm not sure I have a good answer for how to do this. You'd need to get the github mirror to fail.

### Expected behaviour

The vendor hash should be the same regardless if curl is used or git is used to fetch a dependency


### Relevant log output + Additional context

Here's the failed build I got from #475463
```
these 5 derivations will be built:
  /nix/store/v5aakkxdw6m5k693qzisabika5ckhcmd-php-extra-init-8.3.29.ini.drv
  /nix/store/ijycbxga2acrfxqz458b7bhkpkspmmys-php-with-extensions-8.3.29.drv
  /nix/store/8058w1ysl314hhg75gs4pwfrkd0w2a7b-composer-phar-2.9.2.drv
  /nix/store/bc3cg24zjxpgr555dkzpsqbbyydgmyhb-composer-2.9.2.drv
  /nix/store/c12psiijb1j051z0jp1vijm4xnsby1m7-n98-magerun2-composer-vendor-9.1.0.drv
building '/nix/store/v5aakkxdw6m5k693qzisabika5ckhcmd-php-extra-init-8.3.29.ini.drv'...
building '/nix/store/ijycbxga2acrfxqz458b7bhkpkspmmys-php-with-extensions-8.3.29.drv'...
building '/nix/store/8058w1ysl314hhg75gs4pwfrkd0w2a7b-composer-phar-2.9.2.drv'...
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
Running phase: installPhase
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/pqrvb2b8s5197jibgq9qnavddfyxygp7-composer-phar-2.9.2
shrinking /nix/store/pqrvb2b8s5197jibgq9qnavddfyxygp7-composer-phar-2.9.2/bin/composer
checking for references to /build/ in /nix/store/pqrvb2b8s5197jibgq9qnavddfyxygp7-composer-phar-2.9.2...
patching script interpreter paths in /nix/store/pqrvb2b8s5197jibgq9qnavddfyxygp7-composer-phar-2.9.2
building '/nix/store/bc3cg24zjxpgr555dkzpsqbbyydgmyhb-composer-2.9.2.drv'...
Using versionCheckHook
Running phase: unpackPhase
unpacking source archive /nix/store/ks3n1hdsxngkgjq785walka7qfw6qmk5-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: composerInstallConfigureHook
Setting COMPOSER_ROOT_VERSION to 2.9.2
Finished phase: composerInstallConfigureHook
Running phase: buildPhase
Running phase: composerInstallBuildHook
Setting some required environment variables for Composer...
Restoring Composer vendor directory to 'vendor'...
Generating optimized autoloader and restoring 'bin' directory...
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Nothing to install, update or remove
Generating optimized autoload files
Finished phase: composerInstallBuildHook
Running phase: checkPhase
Running phase: composerInstallCheckHook
Finished phase: composerInstallCheckHook
Running phase: installPhase
Running phase: composerInstallInstallHook
Installing binary: bin/composer
Finished phase: composerInstallInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/c5vxziqr61h9q24yd1mnsfci7a1fwg3p-composer-2.9.2
shrinking /nix/store/c5vxziqr61h9q24yd1mnsfci7a1fwg3p-composer-2.9.2/bin/composer
checking for references to /build/ in /nix/store/c5vxziqr61h9q24yd1mnsfci7a1fwg3p-composer-2.9.2...
patching script interpreter paths in /nix/store/c5vxziqr61h9q24yd1mnsfci7a1fwg3p-composer-2.9.2
/nix/store/c5vxziqr61h9q24yd1mnsfci7a1fwg3p-composer-2.9.2/share/php/composer/bin/compile: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/dq53bcgwdx76d8mrrlq73fnav7isa940-php-with-extensions-8.3.29/bin/php"
/nix/store/c5vxziqr61h9q24yd1mnsfci7a1fwg3p-composer-2.9.2/share/php/composer/bin/composer: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/dq53bcgwdx76d8mrrlq73fnav7isa940-php-with-extensions-8.3.29/bin/php"
/nix/store/c5vxziqr61h9q24yd1mnsfci7a1fwg3p-composer-2.9.2/share/php/composer/vendor/justinrainbow/json-schema/bin/validate-json: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/dq53bcgwdx76d8mrrlq73fnav7isa940-php-with-extensions-8.3.29/bin/php"
/nix/store/c5vxziqr61h9q24yd1mnsfci7a1fwg3p-composer-2.9.2/share/php/composer/vendor/seld/jsonlint/bin/jsonlint: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/dq53bcgwdx76d8mrrlq73fnav7isa940-php-with-extensions-8.3.29/bin/php"
/nix/store/c5vxziqr61h9q24yd1mnsfci7a1fwg3p-composer-2.9.2/share/php/composer/vendor/bin/validate-json: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/dq53bcgwdx76d8mrrlq73fnav7isa940-php-with-extensions-8.3.29/bin/php"
/nix/store/c5vxziqr61h9q24yd1mnsfci7a1fwg3p-composer-2.9.2/share/php/composer/vendor/bin/jsonlint: interpreter directive changed from "#!/usr/bin/env php" to "/nix/store/dq53bcgwdx76d8mrrlq73fnav7isa940-php-with-extensions-8.3.29/bin/php"
making symlink relative: /nix/store/c5vxziqr61h9q24yd1mnsfci7a1fwg3p-composer-2.9.2/bin/.composer-wrapped
Running phase: installCheckPhase
Executing versionCheckPhase
Successfully managed to find version 2.9.2 in the output of the command /nix/store/c5vxziqr61h9q24yd1mnsfci7a1fwg3p-composer-2.9.2/bin/composer --version
Composer version 2.9.2 2025-11-19 21:57:25
PHP version 8.3.29 ({{storeDir}}/bin/php)
Run the "diagnose" command to get more detailed diagnostics output.
Finished versionCheckPhase
building '/nix/store/c12psiijb1j051z0jp1vijm4xnsby1m7-n98-magerun2-composer-vendor-9.1.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/xff9gsi41a6i6dh9076dmxx4b8gqck1f-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: composerVendorConfigureHook
Setting COMPOSER_ROOT_VERSION to 9.1.0
Found 'composer.lock' in source root.
Finished phase: composerVendorConfigureHook
Running phase: buildPhase
Running phase: composerVendorBuildHook
Setting some required environment variables for Composer...
Installing Composer dependencies to 'vendor'...
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Package operations: 30 installs, 0 updates, 0 removals
  - Downloading dflydev/dot-access-data (v3.0.3)
  - Downloading symfony/deprecation-contracts (v3.6.0)
  - Downloading psr/container (1.1.2)
  - Downloading fakerphp/faker (v1.24.1)
  - Downloading laminas/laminas-stdlib (3.20.0)
  - Downloading laminas/laminas-servicemanager (3.23.0)
  - Downloading symfony/polyfill-mbstring (v1.33.0)
  - Downloading laminas/laminas-filter (2.41.0)
  - Downloading n98/junit-xml (1.1.0)
  - Downloading psr/log (2.0.0)
  - Downloading symfony/var-dumper (v6.4.24)
  - Downloading symfony/polyfill-intl-normalizer (v1.33.0)
  - Downloading symfony/polyfill-intl-grapheme (v1.33.0)
  - Downloading symfony/polyfill-ctype (v1.33.0)
  - Downloading symfony/string (v6.4.25)
  - Downloading symfony/service-contracts (v3.6.0)
  - Downloading symfony/console (v6.4.25)
  - Downloading nikic/php-parser (v5.6.0)
  - Downloading psy/psysh (v0.12.10)
  - Downloading rmccue/requests (v2.0.15)
  - Downloading psr/event-dispatcher (1.0.0)
  - Downloading symfony/event-dispatcher-contracts (v3.6.0)
  - Downloading symfony/event-dispatcher (v6.4.25)
  - Downloading symfony/finder (v6.4.24)
  - Downloading symfony/process (v6.4.25)
  - Downloading symfony/translation-contracts (v3.6.0)
  - Downloading symfony/polyfill-php83 (v1.32.0)
  - Downloading symfony/validator (v6.4.22)
  - Downloading symfony/yaml (v6.4.21)
  - Downloading twig/twig (v3.21.1)
    Failed to download laminas/laminas-servicemanager from dist: curl error 28 while downloading https://api.github.com/repos/laminas/laminas-servicemanager/zipball/a8640182b892b99767d54404d19c5c3b3699f79b: Failed to connect to api.github.com port 443 after 281 ms: Could not connect to server
    Now trying to download from source
  - Installing dflydev/dot-access-data (v3.0.3): Extracting archive
  - Installing symfony/deprecation-contracts (v3.6.0): Extracting archive
  - Installing psr/container (1.1.2): Extracting archive
  - Installing fakerphp/faker (v1.24.1): Extracting archive
  - Installing laminas/laminas-stdlib (3.20.0): Extracting archive
  - Installing laminas/laminas-servicemanager (3.23.0): Cloning a8640182b8
  - Installing symfony/polyfill-mbstring (v1.33.0): Extracting archive
  - Installing laminas/laminas-filter (2.41.0): Extracting archive
  - Installing n98/junit-xml (1.1.0): Extracting archive
  - Installing psr/log (2.0.0): Extracting archive
  - Installing symfony/var-dumper (v6.4.24): Extracting archive
  - Installing symfony/polyfill-intl-normalizer (v1.33.0): Extracting archive
  - Installing symfony/polyfill-intl-grapheme (v1.33.0): Extracting archive
  - Installing symfony/polyfill-ctype (v1.33.0): Extracting archive
  - Installing symfony/string (v6.4.25): Extracting archive
  - Installing symfony/service-contracts (v3.6.0): Extracting archive
  - Installing symfony/console (v6.4.25): Extracting archive
  - Installing nikic/php-parser (v5.6.0): Extracting archive
  - Installing psy/psysh (v0.12.10): Extracting archive
  - Installing rmccue/requests (v2.0.15): Extracting archive
  - Installing psr/event-dispatcher (1.0.0): Extracting archive
  - Installing symfony/event-dispatcher-contracts (v3.6.0): Extracting archive
  - Installing symfony/event-dispatcher (v6.4.25): Extracting archive
  - Installing symfony/finder (v6.4.24): Extracting archive
  - Installing symfony/process (v6.4.25): Extracting archive
  - Installing symfony/translation-contracts (v3.6.0): Extracting archive
  - Installing symfony/polyfill-php83 (v1.32.0): Extracting archive
  - Installing symfony/validator (v6.4.22): Extracting archive
  - Installing symfony/yaml (v6.4.21): Extracting archive
  - Installing twig/twig (v3.21.1): Extracting archive
Cleaning up Composer 'bin' directory (will be regenerated during install).
Finished phase: composerVendorBuildHook
Running phase: checkPhase
Running phase: composerVendorCheckHook
Finished phase: composerVendorCheckHook
Running phase: installPhase
Running phase: composerVendorInstallHook
Preserving Composer vendor directory from 'vendor'...
Finished phase: composerVendorInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/0ngv8wfsfj7i7rlz40zynyk7kv5n2a24-n98-magerun2-composer-vendor-9.1.0
checking for references to /build/ in /nix/store/0ngv8wfsfj7i7rlz40zynyk7kv5n2a24-n98-magerun2-composer-vendor-9.1.0...
error: hash mismatch in fixed-output derivation '/nix/store/c12psiijb1j051z0jp1vijm4xnsby1m7-n98-magerun2-composer-vendor-9.1.0.drv':
         specified: sha256-0Bk01aU3vicwk9swkv+8VZxcPdaEMOOtp9niNfPfQyA=
                got:    sha256-wrmGSeFnGx90AJ1umdgJJwzotFgHFOfZR0KsE1znJ60=
```

And here's a build where curl didn't fail:

```
this derivation will be built:
  /nix/store/islsshj2pik8j0wsk7w0ayxvzg563w8l-n98-magerun2-composer-vendor-9.1.0.drv
building '/nix/store/islsshj2pik8j0wsk7w0ayxvzg563w8l-n98-magerun2-composer-vendor-9.1.0.drv'...
Running phase: unpackPhase
unpacking source archive /nix/store/xff9gsi41a6i6dh9076dmxx4b8gqck1f-source
source root is source
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
Running phase: composerVendorConfigureHook
Setting COMPOSER_ROOT_VERSION to 9.1.0
Found 'composer.lock' in source root.
Finished phase: composerVendorConfigureHook
Running phase: buildPhase
Running phase: composerVendorBuildHook
Setting some required environment variables for Composer...
Installing Composer dependencies to 'vendor'...
Installing dependencies from lock file
Verifying lock file contents can be installed on current platform.
Package operations: 30 installs, 0 updates, 0 removals
  - Downloading dflydev/dot-access-data (v3.0.3)
  - Downloading symfony/deprecation-contracts (v3.6.0)
  - Downloading psr/container (1.1.2)
  - Downloading fakerphp/faker (v1.24.1)
  - Downloading laminas/laminas-stdlib (3.20.0)
  - Downloading laminas/laminas-servicemanager (3.23.0)
  - Downloading symfony/polyfill-mbstring (v1.33.0)
  - Downloading laminas/laminas-filter (2.41.0)
  - Downloading n98/junit-xml (1.1.0)
  - Downloading psr/log (2.0.0)
  - Downloading symfony/var-dumper (v6.4.24)
  - Downloading symfony/polyfill-intl-normalizer (v1.33.0)
  - Downloading symfony/polyfill-intl-grapheme (v1.33.0)
  - Downloading symfony/polyfill-ctype (v1.33.0)
  - Downloading symfony/string (v6.4.25)
  - Downloading symfony/service-contracts (v3.6.0)
  - Downloading symfony/console (v6.4.25)
  - Downloading nikic/php-parser (v5.6.0)
  - Downloading psy/psysh (v0.12.10)
  - Downloading rmccue/requests (v2.0.15)
  - Downloading psr/event-dispatcher (1.0.0)
  - Downloading symfony/event-dispatcher-contracts (v3.6.0)
  - Downloading symfony/event-dispatcher (v6.4.25)
  - Downloading symfony/finder (v6.4.24)
  - Downloading symfony/process (v6.4.25)
  - Downloading symfony/translation-contracts (v3.6.0)
  - Downloading symfony/polyfill-php83 (v1.32.0)
  - Downloading symfony/validator (v6.4.22)
  - Downloading symfony/yaml (v6.4.21)
  - Downloading twig/twig (v3.21.1)
  - Installing dflydev/dot-access-data (v3.0.3): Extracting archive
  - Installing symfony/deprecation-contracts (v3.6.0): Extracting archive
  - Installing psr/container (1.1.2): Extracting archive
  - Installing fakerphp/faker (v1.24.1): Extracting archive
  - Installing laminas/laminas-stdlib (3.20.0): Extracting archive
  - Installing laminas/laminas-servicemanager (3.23.0): Extracting archive
  - Installing symfony/polyfill-mbstring (v1.33.0): Extracting archive
  - Installing laminas/laminas-filter (2.41.0): Extracting archive
  - Installing n98/junit-xml (1.1.0): Extracting archive
  - Installing psr/log (2.0.0): Extracting archive
  - Installing symfony/var-dumper (v6.4.24): Extracting archive
  - Installing symfony/polyfill-intl-normalizer (v1.33.0): Extracting archive
  - Installing symfony/polyfill-intl-grapheme (v1.33.0): Extracting archive
  - Installing symfony/polyfill-ctype (v1.33.0): Extracting archive
  - Installing symfony/string (v6.4.25): Extracting archive
  - Installing symfony/service-contracts (v3.6.0): Extracting archive
  - Installing symfony/console (v6.4.25): Extracting archive
  - Installing nikic/php-parser (v5.6.0): Extracting archive
  - Installing psy/psysh (v0.12.10): Extracting archive
  - Installing rmccue/requests (v2.0.15): Extracting archive
  - Installing psr/event-dispatcher (1.0.0): Extracting archive
  - Installing symfony/event-dispatcher-contracts (v3.6.0): Extracting archive
  - Installing symfony/event-dispatcher (v6.4.25): Extracting archive
  - Installing symfony/finder (v6.4.24): Extracting archive
  - Installing symfony/process (v6.4.25): Extracting archive
  - Installing symfony/translation-contracts (v3.6.0): Extracting archive
  - Installing symfony/polyfill-php83 (v1.32.0): Extracting archive
  - Installing symfony/validator (v6.4.22): Extracting archive
  - Installing symfony/yaml (v6.4.21): Extracting archive
  - Installing twig/twig (v3.21.1): Extracting archive
Cleaning up Composer 'bin' directory (will be regenerated during install).
Finished phase: composerVendorBuildHook
Running phase: checkPhase
Running phase: composerVendorCheckHook
Finished phase: composerVendorCheckHook
Running phase: installPhase
Running phase: composerVendorInstallHook
Preserving Composer vendor directory from 'vendor'...
Finished phase: composerVendorInstallHook
Running phase: fixupPhase
shrinking RPATHs of ELF executables and libraries in /nix/store/nnznac36k2m33wmy3yg3xxrzj18qnnc5-n98-magerun2-composer-vendor-9.1.0
checking for references to /build/ in /nix/store/nnznac36k2m33wmy3yg3xxrzj18qnnc5-n98-magerun2-composer-vendor-9.1.0...
error: hash mismatch in fixed-output derivation '/nix/store/islsshj2pik8j0wsk7w0ayxvzg563w8l-n98-magerun2-composer-vendor-9.1.0.drv':
         specified: sha256-wrmGSeFnGx90AJ1umdgJJwzotFgHFOfZR0KsE1znJ60=
                got:    sha256-wqaePPMC1OiXwtdhMJzg4AvcYDmJg2Uo2LV7TbZ00ec=
```

### System metadata

system: "x86_64-linux", multi-user?: no, version: nix-env (Nix) 2.33.0, nixpkgs: not found

### Notify maintainers

Do I ping the php team here?

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+bug%22+-label%3A%226.topic%3A+darwin%22+-label%3A%226.topic%3A+nixos%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/475465
