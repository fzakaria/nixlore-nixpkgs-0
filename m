From: "27Aaron" <27Aaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magpie: init at 0.1.1290
Date: Mon, 19 Oct 2026 12:41:21 +0000
Message-ID: <575839.c6267449431@nixpkgs.nixlore.dev>
In-Reply-To: <575839@nixpkgs.nixlore.dev>
References: <575839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575839#issuecomment-6267449431
X-GitHub-Login: 27Aaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for taking so much time to review this package, and for pointing things out round after round — the feedback has helped a lot.

Here is what changed, still in a single commit:

**`withBun`**: I tested `withBun = false` on x86_64-linux. Both outputs build, but plugin installation fails — magpie then downloads the upstream Bun, which is a glibc binary that cannot start on NixOS. Since that configuration is broken on the platform this package targets, I removed the option and always use nixpkgs' Bun.

**`autoSignDarwinBinariesHook`**: it signs each Mach-O file under `$out`, not the `.app` itself. The bundle stays linker-signed, and `codesign --verify --deep --strict` fails with "code has no resources but signature indicates they must be present". So the bundle is still signed explicitly after wrapping.

**Comments**: the one on `preFixup` is gone, and the other explanatory comments were trimmed or removed as well.

**`{pre,post}Fixup`**: following your suggestion, `dontWrapGApps = true` and a single `postFixup` does the wrapping, the desktop `Exec` rewrite and the Darwin signing. I checked that `GIO_EXTRA_MODULES`, `GDK_PIXBUF_MODULE_FILE` and `XDG_DATA_DIRS` are still in the wrapper.

**`mainDarwinApp`**: added.

**Upstream**: most of the patch is Nix-specific (read-only store, the package manager owns updates); the autostart path could be made configurable upstream. The upstream repository currently has pull requests disabled. Once they are enabled I'll send it there, and drop the patch after it lands.

**`nixSelf` and updates**: `nixSelf` is for the autostart entry — without it magpie records `bin/.magpie-wrapped` and loses `MAGPIE_BUN` and the GTK environment. For updates I followed your suggestion and block them directly: a build-time `NixBuild` flag makes `Released()` return false, so there is no `/nix/store` sniffing anymore. The four path checks and five UI strings are gone, and the patch went from 152 to 83 lines. The one remaining `/nix/store` check is the instance lock, so builds of different versions share a single tray instance; happy to drop that too if you prefer.

**`platforms`**: now `with lib.platforms; darwin ++ linux;`. One caveat: `lib.platforms.linux` lists 24 architectures and `bun` only supports three of them, so evaluation fails on e.g. i686.

**macOS**: this version was actually built on aarch64-darwin; `codesign --verify --deep --strict` passes and `magpie-cli` works.

On "still complicated": this round removed `withBun`, merged the fixups, trimmed the comments and shrank the patch. What is left is mostly the branching from building two attributes from one expression and from the Darwin bundle. If there is a specific part you still find complicated, please point at it and I'll change it.

Thanks again for your time and patience.
