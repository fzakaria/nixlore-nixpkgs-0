From: "tomasriveral" <tomasriveral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: hyprlandPlugins.hypr-dynamic-cursors
Date: Sun, 17 May 2026 12:35:14 +0000
Message-ID: <521241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/521241
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

add to `pkgs.hyprlandPlugins.hypr-dynamic-cursors` to `wayland.windowManager.hyprland.plugins`

### Can Hydra reproduce this build failure?

The last build job was manually cancelled.

### Link to Hydra build job

_No response_

### Relevant log output
```console
warning: Git tree '/home/tomasr/nixos' is dirty
building the system configuration...
warning: Git tree '/home/tomasr/nixos' is dirty
error: Cannot build '/nix/store/lbh5p5msn0cgl6rcfi4winj4d1k582xy-hypr-dynamic-cursors-0-unstable-2026-03-09.drv'.
       Reason: builder failed with exit code 2.
       Output paths:
         /nix/store/0amljw5mwmhjkj0a5clhq7gkaq9wz7rf-hypr-dynamic-cursors-0-unstable-2026-03-09
       Last 25 log lines:
       > src/cursor.hpp:32:29: note: candidate is: 'SP<Aquamarine::IBuffer> CDynamicCursors::renderHardware(CPointerManager*, SP<CPointerManager::SMonitorPointerState>, int)'
       >    32 |     SP<Aquamarine::IBuffer> renderHardware(CPointerManager* pointers, SP<CPointerManager::SMonitorPointerState> state, SP<CTexture> texture);
       >       |                             ^~~~~~~~~~~~~~
       > src/cursor.hpp:17:7: note: 'class CDynamicCursors' defined here
       >    17 | class CDynamicCursors {
       >       |       ^~~~~~~~~~~~~~~
       > In file included from /nix/store/0k7clapa02whrg0kagh2yl61vywcfqdz-hyprutils-0.13.1-dev/include/hyprutils/memory/WeakPtr.hpp:4:
       > /nix/store/0k7clapa02whrg0kagh2yl61vywcfqdz-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp: In instantiation of 'Hyprutils::Memory::CUniquePointer<T> Hyprutils::Memory::makeUnique(Args&& ...) [with U = CCursorPassElement; Args = {CCursorPassElement::SRenderData&}]':
       > src/cursor.cpp:148:69:   required from here
       >   148 |     g_pHyprRenderer->m_renderPass.add(makeUnique<CCursorPassElement>(data));
       >       |                                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^~~~~~
       > /nix/store/0k7clapa02whrg0kagh2yl61vywcfqdz-hyprutils-0.13.1-dev/include/hyprutils/memory/UniquePtr.hpp:137:38: error: invalid new-expression of abstract class type 'CCursorPassElement'
       >   137 |             return CUniquePointer<U>(new U(std::forward<Args>(args)...));
       >       |                                      ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > In file included from src/cursor.cpp:31:
       > src/render/CursorPassElement.hpp:10:7: note:   because the following virtual functions are pure within 'CCursorPassElement':
       >    10 | class CCursorPassElement : public IPassElement {
       >       |       ^~~~~~~~~~~~~~~~~~
       > In file included from /nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/render/pass/Pass.hpp:4,
       >                  from /nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/render/OpenGL.hpp:26,
       >                  from src/cursor.cpp:16:
       > /nix/store/z783q2kl2ifzxxjwlrk4705sqrqp73cb-hyprland-0.55.1-dev/include/hyprland/src/render/pass/PassElement.hpp:31:33: note:     'virtual ePassElementType IPassElement::type()'
       >    31 |     virtual ePassElementType    type()                = 0;
       >       |                                 ^~~~
       > make: *** [Makefile:26: out/cursor.o] Error 1
       For full logs, run:
         nix log /nix/store/lbh5p5msn0cgl6rcfi4winj4d1k582xy-hypr-dynamic-cursors-0-unstable-2026-03-09.drv
error: Cannot build '/nix/store/cixdhc2w9sp827qwfhpzvh51dyfi0ihf-hm_hyprhyprland.conf.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5rfbc7w3fr7b8ywpflq3rj8az2al1cn9-hm_hyprhyprland.conf
error: Cannot build '/nix/store/n8jk8awmq0kgzgijy32iqrakvpbc7w0p-activation-script.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/5sy0iy3bavff34pl9xnpnz7x5hzqdybh-activation-script
error: Cannot build '/nix/store/mzi0niks68xfpgml9qaz1igsx6i0kydf-home-manager-generation.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/425hl19fk61xy64kgjwl943aj1ig20h0-home-manager-generation
error: Cannot build '/nix/store/gbcp169zh7gdah6avji512x94w3qnq8h-unit-home-manager-tomasr.service.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/gskprn0s4pr83qrlfc9zxdw6y3gvxz88-unit-home-manager-tomasr.service
error: Cannot build '/nix/store/gdjzcxmzmak204kmhajy4lx3p2q7jhrd-system-units.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/acf1fkg0d9874nhj39k12lm8brz41z5d-system-units
error: Cannot build '/nix/store/06b2csflzd7png1pipf0nq6phi23fzi7-etc.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/b6hpv7ia5r89m01zs22pxdcnh0bbh7da-etc
error: Cannot build '/nix/store/qwgqhv0q92kf3xfmzqjcy8z652mlnggc-nixos-system-nixos-25.11.20260514.d7a713c.drv'.
       Reason: 1 dependency failed.
       Output paths:
         /nix/store/rdds7mwpwhxkx9q9g5y0s3s7nz2f7hzz-nixos-system-nixos-25.11.20260514.d7a713c
Command 'nix --extra-experimental-features 'nix-command flakes' build --print-out-paths '/home/tomasr/nixos/#nixosConfigurations."laptop".config.system.build.toplevel' --no-link' returned non-zero exit status 1.
```
### Additional context

The last hydra build of unstable was cancelled with this package : https://hydra.nixos.org/build/329061229
But last staging build failed : https://hydra.nixos.org/build/328969667

P.S. even though the log says I'm on nixos 25.11 hyprland and this plugin is  set to nixpkgs-unstable

### System metadata

- system: `"x86_64-linux"`
 - host os: `Linux 6.12.87, NixOS, 25.11 (Xantusia), 25.11.20260514.d7a713c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.5`
 - nixpkgs: `/nix/store/jf7h05118kz9qrf7ny5mhln8myf2plz1-source`

### Notify maintainers

@donovanglover

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/521241
