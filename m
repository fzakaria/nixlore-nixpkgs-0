From: "amadejkastelic" <amadejkastelic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.willow: 1.9.0 -> 1.11.0, with lib refactor, adopt, remove invalid test skips
Date: Fri, 18 Jul 2025 14:01:59 +0000
Message-ID: <426297.c3089579941@nixpkgs.nixlore.dev>
In-Reply-To: <426297@nixpkgs.nixlore.dev>
References: <426297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426297#issuecomment-3089579941
X-GitHub-Login: amadejkastelic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 426297`
Commit: `cc547ab0ade14ece07d16a6d2225f313f06c2d5d`

---
### `aarch64-darwin`

  :x: 20 packages failed to build:

- python312Packages.wagtail
- python312Packages.wagtail-factories
- python312Packages.wagtail-factories.dist
- python312Packages.wagtail-localize
- python312Packages.wagtail-localize.dist
- python312Packages.wagtail-modeladmin
- python312Packages.wagtail-modeladmin.dist
- python312Packages.wagtail.dist
- python312Packages.willow
- python312Packages.willow.dist
- python313Packages.wagtail
- python313Packages.wagtail-factories
- python313Packages.wagtail-factories.dist
- python313Packages.wagtail-localize
- python313Packages.wagtail-localize.dist
- python313Packages.wagtail-modeladmin
- python313Packages.wagtail-modeladmin.dist
- python313Packages.wagtail.dist
- python313Packages.willow
- python313Packages.willow.dist

Seems like a test for dependency `wand` is failing on darwin. Can we maybe disable it there?
```
       > =================================== FAILURES ===================================
       > ______________________________ test_sparse_color _______________________________
       >
       >     def test_sparse_color():
       >         with Image(width=10, height=10, background=Color('WHITE')) as img:
       >             colors = {'#F00': (0, 0), '#00F': (9, 9)}
       >             img.sparse_color('barycentric', colors)
       > >           assert img[0, 0] == Color('#F00')
       > E           AssertionError: assert wand.color.Color('srgb(255,0,1.41553e-14)') == wand.color.Color('srgb(255,0,0)')
       > E            +  where wand.color.Color('srgb(255,0,0)') = Color('#F00')
       >
       > tests/image_methods_test.py:2096: AssertionError
       > =========================== short test summary info ============================
       > FAILED tests/image_methods_test.py::test_sparse_color - AssertionError: assert wand.color.Color('srgb(255,0,1.41553e-14)') == wand....
       > ============ 1 failed, 560 passed, 6 skipped, 3 deselected in 7.43s ============
```
Opened a PR: #426397
