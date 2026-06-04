From: "elliotberman" <elliotberman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deviceTree: apply_overlays: Use libufdt instead of libfdt
Date: Thu, 04 Jun 2026 18:36:28 +0000
Message-ID: <506429.c4625063375@nixpkgs.nixlore.dev>
In-Reply-To: <506429@nixpkgs.nixlore.dev>
References: <506429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506429#issuecomment-4625063375
X-GitHub-Login: elliotberman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> maybe build ufdt as a library or something that doesn't require shelling out, because there's a pretty big overhead here...

This is possible, but there aren't Python (or Rust) bindings. I could write a C/C++ program for it.

I wrote a quick comparison to apply an small overlay to a small devicetree. I'm seeing a slowdown on the order from 10 us to 500 us (all of it less than half a millisecond). I don't see more than 20 overlays being applied. That ends up being an overall time increase from <1ms to 10ms. IMO, I don't think anyone is going to notice this slowdown in relation to the overall NixOS closure build. I hope that people will notice the improved debugging messages when things go wrong, which will save them time in the long run!

| metric | master (libfdt FFI) | libufdt (shell-out) | ratio |
| --- | --: | --: | --: |
| min    |  10.20 us | 432.68 us  | ~42x |
| median |  10.74 us | 572.66 us  | ~53x |
| mean   |  11.80 us | 634.63 us  | ~54x |
| stdev  |   1.85 us | 184.07 us  | — |
| max    |  50.13 us | 3445.55 us | — |

I could write a single shell binary that applies all of the overlays in one `fork()`, but not sure if the additional maintenance is worth it.
