From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] helium: init at 0.20.3
Date: Mon, 23 Nov 2026 22:23:06 +0000
Message-ID: <498572.c7115684837@nixpkgs.nixlore.dev>
In-Reply-To: <498572@nixpkgs.nixlore.dev>
References: <498572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498572#issuecomment-7115684837
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ultimately, i still haven't heard from the chromium package maintainers, despite making several attempts to reach out on multiple different platforms. it may be fair to assume they're not interested in accepting this at this point, and may not be any time soon. until that changes, we're on a rather slow and steady road.

If Chromium maintainer bandwidth and review ownership in `pkgs/applications/networking/browsers/chromium` are the main blocker here, would it make sense to package Helium as a prebuilt binary under `pkgs/by-name` instead (similar to `brave`)?

Keeping Helium inside `browsers/chromium` creates a few structural issues beyond initial review:

- **Ownership coupling:** Any change in `browsers/chromium` hits `ci/OWNERS`, adding ongoing review and maintenance load to the Chromium maintainers.
- **Version skew:** Sharing `common.nix` and `update.mjs` couples Helium's patchset to Nixpkgs' Chromium update cadence, which already caused patch failures when versions diverged.
- **Hydra load:** Compiling another Chromium fork from source across architectures adds heavy CI cost for a fast-moving beta browser.

Wrapping upstream binaries avoids all three and allows Helium's own maintainers to push security updates immediately without blocking on Chromium bumps. On the trust/provenance side, upstream (`imputnet/helium-linux` and `imputnet/helium-macos`) already ships:

- GitHub **Immutable Releases** (assets and tags cannot be altered post-publish)
- Automated builds via public GitHub Actions with build logs and JSON release attestations
- Official `x86_64` and `aarch64` Linux tarballs (with `.asc` signatures) and `.deb` packages, plus macOS `.dmg` builds

A source build could still live separately later if `browsers/chromium` is ever factored into a standalone builder like `buildMozillaMach`, without blocking Helium from landing in Nixpkgs in the meantime. Curious what the maintainers and @lveneris think about going the `brave` route first.
