From: "twstagg" <twstagg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trios: init at 1.7.0
Date: Tue, 10 Nov 2026 21:57:44 +0000
Message-ID: <581925.rc4531045709@nixpkgs.nixlore.dev>
In-Reply-To: <581925.rc4528111349@nixpkgs.nixlore.dev>
References: <581925@nixpkgs.nixlore.dev> <581925.rc4528111349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581925#discussion_r4531045709
X-GitHub-Login: twstagg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tr/trios/pubspec.lock.json b/pkgs/by-name/tr/trios/pubspec.lock.json

`pubspecLock` is a required argument of the Flutter wrapper (`pkgs/development/compilers/flutter/{default,flutter,flutter-tools}.nix`), so pub2nix needs the dependency graph at eval time to fetch each package and record its hash. Nix can't read inside the tarball during eval, so the lock has to exist as an in-tree file.

It isn't hand-maintained. `passthru.pubspecSource` generates it from upstream's own `pubspec.lock` with `yq`, and the update script ends with `copyAttrOutputToFile`, so a version bump regenerates it. I checked this by simulation: with the package set back to 1.5.1, where the lock is 459 lines shorter and `git-hashes.json` is missing a dependency that didn't exist then, running the updater chain reproduced the committed files byte-for-byte. `alisthelper`, `butterfly`, `cwtch-ui` and `commet-chat` all use the same pattern, including the committed JSON plus the `pubspecSource` / `copyAttrOutputToFile` pair.

I added a comment in the expression saying why the file is committed, since its absence is probably what made it read as vendoring.
