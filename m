From: "EtienneLescot" <EtienneLescot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openscreen: upstream archived, package frozen at 1.4.0 with a dead homepage
Date: Thu, 20 Aug 2026 14:31:17 +0000
Message-ID: <554708.c5357320827@nixpkgs.nixlore.dev>
In-Reply-To: <554708@nixpkgs.nixlore.dev>
References: <554708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/554708#issuecomment-5357320827
X-GitHub-Login: EtienneLescot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No problem at all, and thanks for the heads-up — and for packaging it in the first place.

I maintain the continuation, so I'm happy to take the package over. Two things before I open anything.

Would you rather remove yourself from `meta.maintainers`, or should my PR do it?

And do you happen to know whether the current 1.4.0 build actually works — recording and exporting, not just launching? It changes the sequencing. Re-pointing `src` at the continuation is easy, but 1.9.6 grew per-platform native components (a compositor addon that carries export, a PipeWire helper) plus a build-time ffmpeg download, and none of those survive `--ignore-scripts` or the sandbox. A straight bump would build, launch, and quietly have no export. If 1.4.0 works today I'd rather do the packaging properly before touching `src` than ship a regression under my own name; if it doesn't, there's less to lose and I can move faster.

Either way I'll add myself to the maintainer list first.
