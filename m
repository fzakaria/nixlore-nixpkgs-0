From: "ljuzig" <ljuzig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnomeExtensions.astra-monitor: cannot detect libgtop
Date: Sun, 04 Jan 2026 15:14:36 +0000
Message-ID: <474449.c3708170950@nixpkgs.nixlore.dev>
In-Reply-To: <474449@nixpkgs.nixlore.dev>
References: <474449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/474449#issuecomment-3708170950
X-GitHub-Login: ljuzig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You’re spot on regarding the technical "best practice" here. The patching method you found is definitely the proper, hermetic Nix way to do it.

The reason I went with the global variable suggestion in the docs is mostly about **stability and the reality of how people install extensions**. When this issue first cropped up (I think around GNOME 45 or 46), patching source code wasn't really an established pattern for extensions yet, and other extensions suggest my very same way.

More importantly, patching introduces a maintenance burden. If I refactor `utils.js` or move an import in a future release, that `replaceVars` patch will fail to apply. Unless there is a package maintainer ready to immediately update the patch in `nixpkgs`, the package breaks.

There’s also the practical reality that many NixOS users still prefer installing directly via `extensions.gnome.org` to get automatic updates (even if it’s not the strict declarative way). In that scenario, the Nix-level patch obviously doesn't apply to the version downloaded from the website, and the extension would crash. The global variable approach ensures the extension works regardless of whether users install it via a declarative package or simply through the browser.

As for side effects, dumping `libgtop` into the global environment is technically "pollution", but it’s a standard library and very unlikely to conflict with anything else. If you’re comfortable maintaining the overlay locally, that is definitely the superior, clean setup! I’m actually very favorable to seeing this patched properly in `nixpkgs` upstream, and I’ll try to help keep it updated if necessary. But for the general documentation, I stick to the solution that is least likely to break for the average user.

**EDIT:** That being said, if I manage to find the time, I might look into opening a Pull Request for the patch myself. However, with the holidays ending, my free time in January is going to be very scarce, so no promises on when (or if) that might happen!
