From: "WitteShadovv" <WitteShadovv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmaster: init at 2.2.1; nixos/portmaster: init
Date: Fri, 31 Jul 2026 17:59:44 +0000
Message-ID: <442904.c5145971532@nixpkgs.nixlore.dev>
In-Reply-To: <442904@nixpkgs.nixlore.dev>
References: <442904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442904#issuecomment-5145971532
X-GitHub-Login: WitteShadovv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for all the feedback, and sorry this took me a while. I rebased the branch and updated Portmaster to v2.2.1. I also reworked quite a lot of the package and module.

The new release of portmaster does this now which I think is great for us: 

> App profiles not migrating correctly when application fingerprints change - https://github.com/safing/portmaster/pull/2181 / https://github.com/safing/portmaster/issues/1997


The package now:

- builds the Go core, Angular UI and Tauri desktop application separately from source
- uses the new upstream `--bin-dir` option, so the old `/usr/lib/portmaster` workaround is no longer necessary
- keeps software updates disabled because the binaries are managed by Nix, while intelligence updates remain enabled
- includes an update script for the core, UI and desktop subpackages

For the module, I tried to address the review feedback:

- `stateDir` is now configurable
- package-derived fingerprints use stable regular expressions without the store hash or package version
- the generated regular expressions match both normal binaries and wrapped binaries such as `.foobar-wrapped`
- `packageMatch` can be customized for unusual layouts, while `extraFingerprints` can add additional matches
- fingerprints now support `env` and `tag` types with their required keys
- failed profile imports now include the affected profile name and Portmaster's response instead of only showing a cryptic curl error
- package executables are referenced through `getExe`/`getExe'`
- the settings option links to the available upstream configuration definitions
- the service uses the read-only package directory through `--bin-dir` and keeps mutable data under `stateDir`

I tested the package build, UI build, Go checks, update script evaluation, NixOS module test and NixOS manual. I also tested it on my own NixOS installation: the core service, declarative settings and profiles, and the desktop GUI are working.

One note for anyone who tested an older revision of this PR: the old module stored its database under `/var/lib/portmaster/runtime/databases`, while the new module uses `/var/lib/portmaster/databases`. Existing testers may need to copy that directory while the service is stopped. This only affects older, unmerged revisions of the PR.

There probably are still things I missed, so another look would be appreciated :) I haven't had a lot of time to test it myself so you may run into problems. I also tried to add comments/documentation/tests if I did something wrong there let me know.
