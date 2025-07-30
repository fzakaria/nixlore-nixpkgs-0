From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] build-support/php: drop unused `moreutils` dependency
Date: Wed, 30 Jul 2025 23:59:19 +0000
Message-ID: <425760.c3138172663@nixpkgs.nixlore.dev>
In-Reply-To: <425760@nixpkgs.nixlore.dev>
References: <425760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425760#issuecomment-3138172663
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This actually broke loading cacerts for us https://github.com/NuschtOS/nuschtpkgs/commit/27984b8e20b1e279396bc5e5f3c234cd555b2870
```
mediawiki-pre-full-composer-vendor> Running phase: unpackPhase
mediawiki-pre-full-composer-vendor> unpacking source archive /nix/store/gywpw1xidgma2nnw1r8r194bzi7gah1l-mediawiki-1.43.2.tar.gz-patched
mediawiki-pre-full-composer-vendor> source root is mediawiki-1.43.2.tar.gz-patched
mediawiki-pre-full-composer-vendor> Running phase: patchPhase
mediawiki-pre-full-composer-vendor> Running phase: updateAutotoolsGnuConfigScriptsPhase
mediawiki-pre-full-composer-vendor> Running phase: configurePhase
mediawiki-pre-full-composer-vendor> Executing composerVendorConfigureHook
mediawiki-pre-full-composer-vendor> Setting COMPOSER_ROOT_VERSION to 1.43.2
mediawiki-pre-full-composer-vendor> Using `composer.lock` file from the source package
mediawiki-pre-full-composer-vendor> Finished composerVendorConfigureHook
mediawiki-pre-full-composer-vendor> Running phase: buildPhase
mediawiki-pre-full-composer-vendor> Executing composerVendorBuildHook
mediawiki-pre-full-composer-vendor> Setting some required environment variables for Composer...
mediawiki-pre-full-composer-vendor> > MediaWiki\Composer\VersionChecker::onEvent
mediawiki-pre-full-composer-vendor> Installing dependencies from lock file (including require-dev)
mediawiki-pre-full-composer-vendor> Verifying lock file contents can be installed on current platform.
mediawiki-pre-full-composer-vendor> Package operations: 102 installs, 5 updates, 6 removals
mediawiki-pre-full-composer-vendor>   - Downloading guzzlehttp/promises (2.2.0)
mediawiki-pre-full-composer-vendor>   - Downloading guzzlehttp/psr7 (2.7.1)
mediawiki-pre-full-composer-vendor>   - Downloading symfony/deprecation-contracts (v3.6.0)
mediawiki-pre-full-composer-vendor>   - Downloading pear/pear-core-minimal (v1.10.16)
mediawiki-pre-full-composer-vendor>   - Downloading wikimedia/zest-css (3.0.4)
mediawiki-pre-full-composer-vendor>   - Removing wikimedia/equivset (1.7.0)
mediawiki-pre-full-composer-vendor>   - Removing jakobo/hotp-php (v2.0.0)
mediawiki-pre-full-composer-vendor>   - Removing endroid/qr-code (5.1.0)
mediawiki-pre-full-composer-vendor>   - Removing dasprid/enum (1.0.5)
mediawiki-pre-full-composer-vendor>   - Removing christian-riesen/base32 (1.6.0)
mediawiki-pre-full-composer-vendor>   - Removing bacon/bacon-qr-code (v3.0.1)
mediawiki-pre-full-composer-vendor>   - Installing cweagans/composer-patches (1.7.3): Cloning e190d4466f
mediawiki-pre-full-composer-vendor>     Install of cweagans/composer-patches failed
mediawiki-pre-full-composer-vendor>
mediawiki-pre-full-composer-vendor> In Git.php line 587:
mediawiki-pre-full-composer-vendor>
mediawiki-pre-full-composer-vendor>   Failed to clone https://github.com/cweagans/composer-patches.git via https,
mediawiki-pre-full-composer-vendor>    ssh protocols, aborting.
mediawiki-pre-full-composer-vendor>
mediawiki-pre-full-composer-vendor>   - https://github.com/cweagans/composer-patches.git
mediawiki-pre-full-composer-vendor>     Cloning into '/build/mediawiki-1.43.2.tar.gz-patched/vendor/cweagans/comp
mediawiki-pre-full-composer-vendor>   oser-patches'...
mediawiki-pre-full-composer-vendor>     fatal: unable to access 'https://github.com/cweagans/composer-patches.git
mediawiki-pre-full-composer-vendor>   /': SSL certificate problem: unable to get local issuer certificate
mediawiki-pre-full-composer-vendor>
mediawiki-pre-full-composer-vendor>   - git@github.com:cweagans/composer-patches.git
mediawiki-pre-full-composer-vendor>     Cloning into '/build/mediawiki-1.43.2.tar.gz-patched/vendor/cweagans/comp
mediawiki-pre-full-composer-vendor>   oser-patches'...
mediawiki-pre-full-composer-vendor>     error: cannot run ssh: No such file or directory
mediawiki-pre-full-composer-vendor>     fatal: unable to fork
mediawiki-pre-full-composer-vendor>
mediawiki-pre-full-composer-vendor>
mediawiki-pre-full-composer-vendor> install [--prefer-source] [--prefer-dist] [--prefer-install PREFER-INSTALL] [--dry-run] [--download-only] [--dev] [--no-suggest] [--no-dev] [--no-autoloader] [--no-progress] [--no-install] [--audit] [--audit-format AUDIT-FORMAT] [-v|vv|vvv|--verbose] [-o|--optimize-autoloader] [-a|--classmap-authoritative] [--apcu-autoloader] [--apcu-autoloader-prefix APCU-AUTOLOADER-PREFIX] [--ignore-platform-req IGNORE-PLATFORM-REQ] [--ignore-platform-reqs] [--] [<packages>...]
mediawiki-pre-full-composer-vendor>
error: builder for '/nix/store/xi8d6ns0iplsasy4hgz4mdganrpz1fkq-mediawiki-pre-full-composer-vendor-1.43.2.drv' failed with exit code 1
```
I fixed it with https://github.com/NuschtOS/nuschtpkgs/commit/27984b8e20b1e279396bc5e5f3c234cd555b2870
