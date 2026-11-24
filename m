From: "Daaboulex" <Daaboulex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mangohud: use upstream Vulkan layer names
Date: Tue, 24 Nov 2026 22:39:11 +0000
Message-ID: <592721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592721
X-GitHub-Login: Daaboulex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking up some issues regarding MangoHud: I was trying to get MAKO, a frame generation tool, to work on my system, and noticed it could not find MangoHud because it looks for the original layer names.

nixpkgs patched these names in #231874, adding the bitness (`_64`, `_32`) to the layer name to make it work back then. Since MangoHud v0.7.0 this is fixed upstream, so we can remove this patch, and tools that rely on MangoHud's original names don't need to be hand maintained on Nix. This aligns nixpkgs with upstream, so applications built for other distros don't each need a patch in nixpkgs. That's why I propose this fix.

When running tests GOverlay fails to build on my system when using lazbuild reporting "Failed to create new thread", and it fails the same way on master without this fix.

References:
- #230978
- #231874
- flightlessmango/MangoHud@5754ca13ee2cdf19a76b4fc79dd914a58d6371f5
- Daaboulex/mako-nix#2

Assisted-by: Claude Code (Claude Opus 5.5)

Test output (x86_64-linux)
```
== base 2786a2a72 (nixos-unstable; pkgs/by-name/ma/mangohud/package.nix is identical to master)
== manifest names
old MangoHud.x86_64.json: "name": "VK_LAYER_MANGOHUD_overlay_64_x86_64"
old MangoHud.x86.json: "name": "VK_LAYER_MANGOHUD_overlay_32_x86"
new MangoHud.x86_64.json: "name": "VK_LAYER_MANGOHUD_overlay_x86_64"
new MangoHud.x86.json: "name": "VK_LAYER_MANGOHUD_overlay_x86"
== loader, both manifests in one folder, MANGOHUD=1
old vt64: vulkaninfo exit 0
Insert instance layer "VK_LAYER_MANGOHUD_overlay_64_x86_64" (/nix/store/…-mangohud-0.8.4/lib/mangohud/libMangoHud.so)
old vt32: vulkaninfo exit 0
Insert instance layer "VK_LAYER_MANGOHUD_overlay_32_x86" (/nix/store/…-mangohud-0.8.4/lib/mangohud/libMangoHud.so)
new vt64: vulkaninfo exit 0
Insert instance layer "VK_LAYER_MANGOHUD_overlay_x86_64" (/nix/store/…-mangohud-0.8.4/lib/mangohud/libMangoHud.so)
new vt32: vulkaninfo exit 0
Insert instance layer "VK_LAYER_MANGOHUD_overlay_x86" (/nix/store/…-mangohud-0.8.4/lib/mangohud/libMangoHud.so)
== MANGOHUD=1 mako-launch
mako old: exit 0
MAKO Renderer: MangoHud unavailable: no compatible host MangoHud manifest
Insert instance layer "VK_LAYER_MAKO_render" (/nix/store/…-mako-renderer-5.0.0/lib/libmako-render.so)
mako new: exit 0
Insert instance layer "VK_LAYER_MAKO_render" (/nix/store/…-mako-renderer-5.0.0/lib/libmako-render.so)
Insert instance layer "VK_LAYER_MANGOHUD_overlay_x86_64" (/nix/store/…-mangohud-0.8.4/lib/mangohud/libMangoHud.so)
== names used
old: "name": "VK_LAYER_MANGOHUD_overlay_32_x86" / "name": "VK_LAYER_MANGOHUD_overlay_64_x86_64"
new: "name": "VK_LAYER_MANGOHUD_overlay_x86" / "name": "VK_LAYER_MANGOHUD_overlay_x86_64"
same: "name": "VK_LAYER_MANGOHUD_overlay" / "name": "VK_LAYER_MANGOHUD_overlay"
== which MangoHud layer each app loads, by folder order
old  32-first  vt64 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_64_x86_64" (mangohud-0.8.4/lib/mangohud/libMangoHud.so)
old  32-first  vt32 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_32_x86" (mangohud-0.8.4/lib/mangohud/libMangoHud.so)
old  64-first  vt64 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_64_x86_64" (mangohud-0.8.4/lib/mangohud/libMangoHud.so)
old  64-first  vt32 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_32_x86" (mangohud-0.8.4/lib/mangohud/libMangoHud.so)
new  32-first  vt64 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_x86_64" (mangohud-0.8.4/lib/mangohud/libMangoHud.so)
new  32-first  vt32 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_x86" (mangohud-0.8.4/lib/mangohud/libMangoHud.so)
new  64-first  vt64 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_x86_64" (mangohud-0.8.4/lib/mangohud/libMangoHud.so)
new  64-first  vt32 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay_x86" (mangohud-0.8.4/lib/mangohud/libMangoHud.so)
same 32-first  vt64 exit=0 NO MangoHud layer inserted
same 32-first  vt32 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay" (mangohud-0.8.4/lib/mangohud/libMangoHud.so)
same 64-first  vt64 exit=0 Insert instance layer "VK_LAYER_MANGOHUD_overlay" (mangohud-0.8.4/lib/mangohud/libMangoHud.so)
same 64-first  vt32 exit=0 NO MangoHud layer inserted
```
Test scripts
```bash
set -u
w=$HOME/.cache/nixpkgs-mangohud-test
cd "$w/nixpkgs" || exit 1
echo "== base $(git rev-parse --short HEAD)"
nix-build -A mangohud --out-link "$w/old" >/dev/null || { echo "old build failed"; exit 1; }
nix-build -A vulkan-tools --out-link "$w/vt64" >/dev/null || exit 1
nix-build -A pkgsi686Linux.vulkan-tools --out-link "$w/vt32" >/dev/null || exit 1
nix-build -A python3 --out-link "$w/py" >/dev/null || exit 1
git apply "$w/mangohud.patch" || { echo "patch did not apply"; exit 1; }
git diff --stat
echo "== build $(date +%H:%M)"
nix-build -A mangohud --out-link "$w/new" 2>&1 | tail -3
[ -e "$w/new" ] || { echo "new build failed"; exit 1; }
echo "== built $(date +%H:%M)"
echo "== manifest names"
for v in old new; do for f in "$w/$v"/share/vulkan/implicit_layer.d/*.json; do echo "$v $(basename "$f"): $(grep -o '"name": *"[^"]*"' "$f")"; done; done
loader() {
    env -i PATH=/run/current-system/sw/bin HOME="$w/home" XDG_RUNTIME_DIR=/run/user/1000 \
        XDG_DATA_DIRS="$w/$1/share:/run/opengl-driver/share:/run/opengl-driver-32/share" \
        MANGOHUD=1 VK_LOADER_DEBUG=layer "$w/$2/bin/vulkaninfo" --summary > "$w/$1-$2.log" 2>&1
    echo "$1 $2: vulkaninfo exit $?"
    grep -E "Insert instance layer \"VK_LAYER_MANGOHUD" "$w/$1-$2.log" | sort -u
}
mkdir -p "$w/home"
echo "== loader, both manifests in one folder, MANGOHUD=1"
for v in old new; do for t in vt64 vt32; do loader "$v" "$t"; done; done
mako() {
    env -i PATH="$w/py/bin:/run/current-system/sw/bin:/etc/profiles/per-user/user/bin" HOME="$w/home" \
        XDG_CACHE_HOME="$w/cache-$1" XDG_CONFIG_HOME="$w/config" XDG_DATA_HOME="$w/data" XDG_RUNTIME_DIR=/run/user/1000 \
        XDG_DATA_DIRS="$w/$1/share:/run/opengl-driver/share:/run/opengl-driver-32/share" \
        MANGOHUD=1 VK_LOADER_DEBUG=layer mako-launch "$w/vt64/bin/vulkaninfo" --summary > "$w/mako-$1.log" 2>&1
    echo "mako $1: exit $?"
    grep -E "MangoHud unavailable|Insert instance layer \"VK_LAYER_(MANGOHUD|MAKO)" "$w/mako-$1.log" | sort -u
}
echo "== MANGOHUD=1 mako-launch"
for v in old new; do mako "$v"; done
echo "== done $(date +%H:%M)"
```
```bash
set -u
w=$HOME/.cache/nixpkgs-mangohud-test
o="$w/order"
rm -rf "$o"
mkdir -p "$o"
for v in old new same; do
    src=$([ "$v" = same ] && echo new || echo "$v")
    for arch in x86 x86_64; do
        for slot in first second; do mkdir -p "$o/$v/$slot-$arch/vulkan/implicit_layer.d"; done
    done
    for arch in x86 x86_64; do
        m="$w/$src/share/vulkan/implicit_layer.d/MangoHud.$arch.json"
        [ -e "$m" ] || { echo "missing $m"; exit 1; }
        for slot in first second; do
            d="$o/$v/$slot-$arch/vulkan/implicit_layer.d/MangoHud.$arch.json"
            if [ "$v" = same ]; then
                sed -E 's/"name": *"VK_LAYER_MANGOHUD_overlay[^"]*"/"name": "VK_LAYER_MANGOHUD_overlay"/' "$(readlink -f "$m")" > "$d"
            else
                cp "$(readlink -f "$m")" "$d"
            fi
        done
    done
done
echo "== names used"
for v in old new same; do echo "$v: $(grep -ho '"name": *"[^"]*"' "$o/$v"/first-x86/vulkan/implicit_layer.d/*.json) / $(grep -ho '"name": *"[^"]*"' "$o/$v"/first-x86_64/vulkan/implicit_layer.d/*.json)"; done
run() {
    v=$1 order=$2 app=$3
    if [ "$order" = 32-first ]; then dirs="$o/$v/first-x86:$o/$v/second-x86_64"; else dirs="$o/$v/first-x86_64:$o/$v/second-x86"; fi
    log="$o/$v-$order-$app.log"
    env -i PATH=/run/current-system/sw/bin HOME="$w/home" XDG_RUNTIME_DIR=/run/user/1000 \
        XDG_DATA_DIRS="$dirs:/run/opengl-driver/share:/run/opengl-driver-32/share" \
        MANGOHUD=1 VK_LOADER_DEBUG=layer "$w/$app/bin/vulkaninfo" --summary > "$log" 2>&1
    rc=$?
    ins=$(grep -oE 'Insert instance layer "VK_LAYER_MANGOHUD[^"]*" \([^)]*\)' "$log" | sort -u | sed -E 's#\(/nix/store/[a-z0-9]{32}-#(#')
    printf '%-4s %-9s %-4s exit=%s %s\n' "$v" "$order" "$app" "$rc" "${ins:-NO MangoHud layer inserted}"
}
echo "== which MangoHud layer each app loads, by folder order"
for v in old new same; do for order in 32-first 64-first; do for app in vt64 vt32; do run "$v" "$order" "$app"; done; done; done
```
nixpkgs-review (x86_64-linux, base e3e54585b)
### `x86_64-linux`

  ⏩ 1 package blacklisted:

- tests.nixos-functions.nixos-test

  ❌ 1 package failed to build:

- goverlay

  ✅ 7 packages built:

- nixpkgs-manual
- mangohud
- mangojuice
- nero-umu
- bottles-unwrapped
- epic-games-launcher
- bottles
```
$ nix-build -A goverlay --check   # base e3e54585b, without this change
Exception=Failed to create new thread
Failed to create new thread.
error: Cannot build '/nix/store/…-goverlay-1.9.4.drv'.
       Reason: builder failed with exit code 217.
       >   Exception=Failed to create new thread
       > Failed to create new thread.
```
## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [x] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/592721
base-commit: 57275be9b3c4c282dbf08f3e6984854041e51b04
