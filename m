From: "pan93412" <pan93412@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] d2: 0.8.1 -> 0.9.0
Date: Wed, 16 Sep 2026 11:53:53 +0000
Message-ID: <563115.c5696994012@nixpkgs.nixlore.dev>
In-Reply-To: <563115@nixpkgs.nixlore.dev>
References: <563115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563115#issuecomment-5696994012
X-GitHub-Login: pan93412
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> get rid of playwright dependency

Done & committed. I have tested it automatically with Claude Code, and confirmed d2 now generates images on macOS:

https://github.com/user-attachments/assets/81511de9-1801-4392-b49c-5be8b7309381

Also, I ran the same commands on `linux-aarch64` and `linux-amd64` and confirmed it generates the same figures.

Test reports generated with Claude Code
## Test results

Change under test: commit `1708835778e7` ("d2: drop Playwright dependency"), which removes
`playwright-driver.browsers`, `libgbm`, `libdrm`, the `withImageSupport` option, and the
`makeWrapper`/`LD_LIBRARY_PATH` wrapper.

Rationale: d2 0.9.0 replaced the headless-browser renderer with a pure Go rasterizer in
`d2renderers/d2raster`. Upstream's `TestRasterPackageHasNoIOCapabilities` asserts across six
GOOS/GOARCH targets that the rasterizer's dependency closure contains no `os/exec`, `net`,
or `plugin`, so no browser can be involved.

### No behavioural change

On aarch64-linux I built both the pre-change package (`HEAD~1`, with Playwright and the
wrapper) and the post-change package, and rendered the same diagram with each:
```
1ceba7cfab609c0697599ad646fae47a429ca587900c3ba7474b13b9ed6c3bcc  old-out.png
1ceba7cfab609c0697599ad646fae47a429ca587900c3ba7474b13b9ed6c3bcc  new-out.png
```
Byte-identical. The x86_64-linux build produces the same hash, so output is also
reproducible across architectures.

### Platforms

| | aarch64-darwin | aarch64-linux | x86_64-linux |
|---|---|---|---|
| Build + full test suite | ✅ | ✅ | ✅ |
| `d2 --version` → `v0.9.0` | ✅ | ✅ | ✅ |
| png / svg / pdf / pptx | ✅ | ✅ | ✅ |
| png with `--sketch`, `md` and `latex` blocks | ✅ | ✅ | ✅ |
| gif via `--animate-interval` | ✅ | ✅ | ✅ |
| Runtime closure | 56 MiB | 101 MiB | 95 MiB |
| Browser deps in closure | 0 | 0 | 0 |
| `$out/bin/d2` is a plain binary, not a wrapper | ✅ | ✅ | ✅ |

aarch64-linux was an OrbStack NixOS VM; x86_64-linux was a separate Ubuntu server.
Rendered PNGs were inspected visually, not just checked for file type.

### Closure size

On Linux, where `withImageSupport` used to default to on, the runtime closure drops from
**2612 MiB to 101 MiB** (-96%). The removed paths were `playwright-chromium`,
`playwright-chromium-headless-shell`, `playwright-webkit`, `playwright-firefox`,
`playwright-browsers`, `mesa-libgbm`, and three `libdrm` outputs.

On Darwin the closure is unchanged, because `libdrm` is unavailable there and
`withImageSupport` already defaulted to off — which also means image export previously did
not work on Darwin at all and now does.

### nixpkgs-review
```
--------- Report for 'x86_64-linux' ---------
1 package built: d2
Commit: 1708835778e7cbefd46219eea7ffb84756277bbd
```
Only d2 rebuilds; no reverse dependencies are affected. `withImageSupport` had no consumers
elsewhere in Nixpkgs, so removing the option breaks nothing.

### Unrelated pre-existing upstream issues

While testing with a CJK label I found two font problems. Both predate this change — proven
by the byte-identical PNGs above — and are upstream issues, not packaging ones. Noting them
here only so they are not mistaken for regressions:

1. `systemFontRoots` (`d2renderers/d2fonts/fallback.go:886`) scans only `/usr/share/fonts`
   and `/usr/local/share/fonts` on Linux. It does not consult fontconfig or `XDG_DATA_DIRS`,
   so on NixOS the non-Latin font fallback never finds anything and CJK/Arabic/Hebrew text
   renders as tofu.
2. `.ttc`/`.otc` collections are accepted by `isFontPath` but do not actually resolve. Using
   wqy-microhei as a control: installed as `.ttc` the output is bit-identical to having no
   font at all; extracting face 0 to `.ttf` makes CJK render correctly. Verified with three
   different `.ttc` files.
