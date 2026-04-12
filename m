From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] lib/types: add types.record and use it for hot attrsOf-submodule options
Date: Sun, 12 Apr 2026 07:50:35 +0000
Message-ID: <509197.c4231025633@nixpkgs.nixlore.dev>
In-Reply-To: <509197@nixpkgs.nixlore.dev>
References: <509197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509197#issuecomment-4231025633
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made this as a POC for @hsjobeki / @roberth  who had a similar idea.

Here are the perf numbers for nixos minimal:

   | metric             | master `968bc28` | types-record `89b7464` | Δ           |
   |--------------------|-----------------:|-----------------------:|------------:|
   | cpuTime min (s)    |            4.824 |                  3.772 | **−21.8 %** |
   | cpuTime median (s) |            4.907 |                  3.936 | **−19.8 %** |
   | nrThunks           |        5,918,099 |              4,467,647 | **−24.5 %** |
   | nrFunctionCalls    |        3,957,879 |              2,945,412 | **−25.6 %** |
   | gc.totalBytes      |         488.8 MB |               397.0 MB | **−18.8 %** |
   | sets.elements      |       10,305,750 |              9,208,483 |    −10.6 %  |
   | list.concats       |          156,809 |                119,609 |    −23.7 %  |
   | nrOpUpdates        |          532,685 |                386,861 |    −27.4 %  |
   | maxRSS (KiB, min)  |          611,588 |                592,928 |     −3.1 %  |

This looks like it's worth it but we have to be careful because it changes the semantics and it also needs a changelog for out-of-tree extensions of submodules.
