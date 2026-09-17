From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] warzone2100: fix build with vulkan-headers 1.4.350+
Date: Thu, 17 Sep 2026 11:01:08 +0000
Message-ID: <564173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564173
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`warzone2100` has been failing on Hydra since the vulkan-headers 1.4.341 -> 1.4.350 bump in b3147b179a9b ([latest failed build](https://hydra.nixos.org/build/345438121)):

```
lib/ivis_opengl/gfx_api_vk.cpp:4258:95: error: 'eVkColorspaceSrgbNonlinear'
    is not a member of 'vk::ColorSpaceKHR'
```

## Backported patches:

* [Warzone2100/warzone2100#4918](https://github.com/Warzone2100/warzone2100/pull/4918): replaces the deprecated alias removed which fixes the failing build.
* [Warzone2100/warzone2100#5026](https://github.com/Warzone2100/warzone2100/pull/5026): avoids passing a null pointer and therefore fixes a runtime crash with the updated vulkan headers.

Both patches are in upstream master only, which are not part of an official release yet, so they can be dropped on the next version bump.

No backport needed as stable is still on `1.4.341.0`.

## Things done

* Built and run on x86_64-linux.
* `nixosTests.warzone2100` passes. (**note:** uses the OpenGL backend, not Vulkan)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/564173
base-commit: b2dbb5dbf7b9cd214e8d3ef4d33c791ff0de51cb
