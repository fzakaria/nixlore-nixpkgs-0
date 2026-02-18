From: "zeromind" <zeromind@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avdump3: fix runtime on .NET 8
Date: Wed, 18 Feb 2026 17:25:22 +0000
Message-ID: <491267.c3922138695@nixpkgs.nixlore.dev>
In-Reply-To: <491267@nixpkgs.nixlore.dev>
References: <491267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491267#issuecomment-3922138695
X-GitHub-Login: zeromind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the safest path is to stay on B8293 and just try and fix the .NET version problem. Patch the `runtimeconfig.json` to allow roll-forward to .NET 8/10, or use `dotnet-runtime_6` if we're okay with marking it insecure. Smallest possible change.

`roll-forward` is probably the best approach on your side for now.

> Also, since you have a line to the dev via IRC, would it be worth asking if they'd be able to open source AVD3AniDBModule? That's the only closed-source piece. If it were MIT like the rest, we could build the whole thing from source and drop `unfree` entirely.

I'm not the developer of AVDump3, but I can tell you from moderating changes in AniDB:

The main point of the prebuilt binaries provided (by AniDB) is having a **consistent and predictable output** for a given input, more so than it being portable. The main requirement necessitates it being shipped portable including the dependencies that need to be "static".

Updating any of the dependencies requires a lot of regression/change testing, e.g. MediaInfoLib (MIL) regularily changes what and how it detects (audio/video/subtitle) streams, and what strings it returns for them, the bitrate it detects for a stream, etc.

Using arbitrary MIL versions and/or build flags can and will not be supported, it's too high of a burden/maintenance effort on the AniDB side to e.g. make sure every combination of MIL version/build flags has every codec it detects mapped to the right values in the AniDB-internal codec fields for streams.
So that's not really an option.

@JamieMagee
> The upstream dev does seem active (five releases in November 2025), but everything since B8293 has been tagged as prerelease on GitHub. There's no indication of when a stable release with a new AniDB module might happen, and the anidb CDN hasn't been updated in over four years.

See above as to why it's pre-release.

For the "no indication"; if you tried to reach to AniDB about this, sorry to have missed you. At least I don't recall anyone asking about this.
Depending on what it is; creating issues or discussions in the upstream repo for AVDump3 (https://github.com/DvdKhl/AVDump3) is an option, or one of AniDB's IRC channels on SynIRC (see https://wiki.anidb.net/IRC:Channels) for everything else.
