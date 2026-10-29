From: "sun617" <sun617@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: point notify-send at libnotify store path
Date: Thu, 29 Oct 2026 10:57:16 +0000
Message-ID: <580423.c6494806922@nixpkgs.nixlore.dev>
In-Reply-To: <580423@nixpkgs.nixlore.dev>
References: <580423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580423#issuecomment-6494806922
X-GitHub-Login: sun617
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks — all three applied, force-pushed as 273322aa.

- **Closure**: you are right, and my sentence understated it. Measured with `nix path-info -S` on both outputs from the same nixpkgs revision: **77 MB → 110 MB** (+33 MB, +43%), because `libnotify` brings glib, gdk-pixbuf, libtiff, lerc and friends along. The PR body now states the number and the packages instead of "grows by that package", and the commit message carries it too. (Your 81 → 115 MB is the same delta; the absolute values differ a bit because the revision I built against is a couple of days behind master.)
- `"${libnotify}/bin/notify-send"` → `${lib.getExe' libnotify "notify-send"}`. Rebuilt afterwards: `bin/herdr` is byte-identical to the previous build, as both spellings resolve to the same store path.
- Comment cut down to one line; the commit message keeps the long version.

`nixpkgs-review` is still not run from my side — happy to put x86_64-linux / aarch64-darwin numbers in a comment if you want them before merging.
