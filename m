From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tests.fetchgit.withGitConfig: fix evaluation in cross
Date: Mon, 02 Mar 2026 01:33:01 +0000
Message-ID: <494233.c3981547386@nixpkgs.nixlore.dev>
In-Reply-To: <494233@nixpkgs.nixlore.dev>
References: <494233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494233#issuecomment-3981547386
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this test fails for me even for native compilation, with or without this PR applied (log below). reverting ad90665682f3ab433ec633390386700b9a1a1337 fixes that.
```
$ git rev-parse HEAD
2e270245c4ea0bb0a8f81db270b2b5c26d5b80ea
$ nix-build -A tests.fetchgit.withGitConfig
this derivation will be built:
  /nix/store/2fkz894vh0awq7av9s8jmi5sl7x1rjis-fetchgit-with-config-salted-0wf44b941k6f.drv
building '/nix/store/2fkz894vh0awq7av9s8jmi5sl7x1rjis-fetchgit-with-config-salted-0wf44b941k6f.drv'...
structuredAttrs is enabled
exporting https://doesntexist.forsure/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/jjvk4g5yicnyx7v06s3xzsiqbwmk47lf-fetchgit-with-config-salted-0wf44b941k6f
Initialized empty Git repository in /nix/store/jjvk4g5yicnyx7v06s3xzsiqbwmk47lf-fetchgit-with-config-salted-0wf44b941k6f/.git/
fatal: unable to access 'https://doesntexist.forsure/NixOS/nix/': Could not resolve host: doesntexist.forsure
fatal: unable to access 'https://doesntexist.forsure/NixOS/nix/': Could not resolve host: doesntexist.forsure
ERROR: `git fetch' failed.
This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
fatal: unable to access 'https://doesntexist.forsure/NixOS/nix/': Could not resolve host: doesntexist.forsure
Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://doesntexist.forsure/NixOS/nix.
error: builder for '/nix/store/2fkz894vh0awq7av9s8jmi5sl7x1rjis-fetchgit-with-config-salted-0wf44b941k6f.drv' failed with exit code 1;
       last 9 log lines:
       > structuredAttrs is enabled
       > exporting https://doesntexist.forsure/NixOS/nix (rev 9d9dbe6ed05854e03811c361a3380e09183f4f4a) into /nix/store/jjvk4g5yicnyx7v06s3xzsiqbwmk47lf-fetchgit-with-config-salted-0wf44b941k6f
       > Initialized empty Git repository in /nix/store/jjvk4g5yicnyx7v06s3xzsiqbwmk47lf-fetchgit-with-config-salted-0wf44b941k6f/.git/
       > fatal: unable to access 'https://doesntexist.forsure/NixOS/nix/': Could not resolve host: doesntexist.forsure
       > fatal: unable to access 'https://doesntexist.forsure/NixOS/nix/': Could not resolve host: doesntexist.forsure
       > ERROR: `git fetch' failed.
       > This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags' and without `--depth=1'...
       > fatal: unable to access 'https://doesntexist.forsure/NixOS/nix/': Could not resolve host: doesntexist.forsure
       > Unable to checkout 9d9dbe6ed05854e03811c361a3380e09183f4f4a from https://doesntexist.forsure/NixOS/nix.
       For full logs, run:
            nix log /nix/store/2fkz894vh0awq7av9s8jmi5sl7x1rjis-fetchgit-with-config-salted-0wf44b941k6f.drv
```
this is straight out of a nixpkgs clone. every other test in this file builds right. i try to minimize impurities when working on nixpkgs. particularly, this is what nix renders my config to be:
```
$ nix-instantiate --eval --strict --impure -A 'config'
{ allowAliases = true; allowBroken = false; allowDeprecatedx86_64Darwin = false; allowUnfree = false; allowUnfreePackages = [ ]; allowUnsupportedSystem = false; allowVariants = true; assertions = [ ]; checkMeta = false; configurePlatformsByDefault = false; contentAddressedByDefault = false; cudaCapabilities = [ ]; cudaForwardCompat = true; cudaSupport = false; doCheckByDefault = false; enableParallelBuildingByDefault = false; fetchedSourceNameDefault = "source"; gitConfig = { }; gitConfigFile = null; hashedMirrors = [ "https://tarballs.nixos.org" ]; microsoftVisualStudioLicenseAccepted = false; npmRegistryOverrides = { }; npmRegistryOverridesString = "{}"; problems = { handlers = { }; matchers = [ { assertions = [ ]; handler = "warn"; kind = "removal"; name = null; package = null; } ]; }; replaceBootstrapFiles = { __functionArgs = { }; __functor = <LAMBDA>; }; replaceStdenv = null; rewriteURL = { __functionArgs = { }; __functor = <LAMBDA>; }; rocmSupport = false; showDerivationWarnings = [ ]; strictDepsByDefault = false; structuredAttrsByDefault = false; warnUndeclaredOptions = false; warnings = [ ]; }
```
AFAICT this test is broken on master. @emilazy should we revert ad90665682f3ab433ec633390386700b9a1a1337?
