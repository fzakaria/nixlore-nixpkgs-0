From: "staticdev" <staticdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] navidromePlugins: refactor to add buildNavidromeRustPlugin; lyrics-plugin: init at 8.1.0
Date: Mon, 27 Jul 2026 08:19:29 +0000
Message-ID: <541813.c5088965591@nixpkgs.nixlore.dev>
In-Reply-To: <541813@nixpkgs.nixlore.dev>
References: <541813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541813#issuecomment-5088965591
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tebriel Thanks, the `nd-lyrics` naming concern is resolved and I verified that Navidrome discovers the plugin successfully. I found two compatibility issues in the broader refactor:

1. navidrome/package.nix now accesses `plugin.bundleName` unconditionally. Existing custom plugins accepted by `services.navidrome.plugins` may only expose `pname;` I reproduced an evaluation failure with attribute `bundleName` missing. Could this use `${plugin.bundleName or plugin.pname}`?
2. Changing the existing Apple Music and Discord bundle stems changes their persistent Navidrome plugin IDs, resetting enablement on upgrade. Could their existing filenames remain unchanged, while only the new Lyrics package specifies `bundleName = "nd-lyrics"`?

Apart from these compatibility issues, package builds, archive validation, Navidrome composition, and both Rust and Go plugin VM discovery tests pass.
