From: "tincotema" <tincotema@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytango: 10.3.1 -> 10.3.2
Date: Thu, 19 Nov 2026 08:08:49 +0000
Message-ID: <587886.r5971373181@nixpkgs.nixlore.dev>
In-Reply-To: <587886@nixpkgs.nixlore.dev>
References: <587886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587886#pullrequestreview-5971373181
X-GitHub-Login: tincotema
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested on NixOS (x86_64-linux): pytango 10.3.2 with quango 3.4.2 and pluto 3.4.6 built from this PR, against real Tango devices. Reading and writing attributes works in both.

Checked the [10.3.2 changelog](https://gitlab.com/tango-controls/pytango/-/releases/v10.3.2): bugfix release (GIL/deadlock fixes, crash fix for writing a non-existent attribute, memory leak fixes). The `tango.utils` package split (!1080) keeps `scalar_to_array_type` public, which quango uses; pluto and zapf don't use any of the changed APIs.

AI disclosure: Claude Code helped me check the changelog and the API usage; I tested the packages myself.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587886`
Commit: `86678a25ab1985de37994a630841357674935d51`

---
### `x86_64-linux`

  ✅ 6 packages built:

- python313Packages.pytango
- python313Packages.pluto
- python314Packages.pluto
- python314Packages.pytango
- python314Packages.quango
- python313Packages.quango

Reviewed-by: tincotema <tincotema@users.noreply.github.com>
