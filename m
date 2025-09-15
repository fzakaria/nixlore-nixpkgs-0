From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 15 Sep 2025 15:19:48 +0000
Message-ID: <442652.c3292729945@nixpkgs.nixlore.dev>
In-Reply-To: <442652@nixpkgs.nixlore.dev>
References: <442652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442652#issuecomment-3292729945
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I opened [442184](https://redirect.github.com/NixOS/nixpkgs/pull/442184) a few days ago to temporarily revert to building with Tcl/Tk 8.6 and to enable tests to hopefully catch Tcl/Tk incompatibilities like this in the future.

@thunze: Thank you very much.
I take it that this is supposed to be a stop-gap measure and not a permanent solution.?
Meaning that with *Tkinter* dropping support for 3.11 we'd need to either drop *Tkinter* as a dependency (if at all possible, didn't look into it yet), or move to Python 3.12 (which is preferable anyway).
Or of course vendor the older version, but since we're talking about *unstable* here it'd be cool to get the version bump in before the next release instead of doing so Later™.

> same thing

Switching *off* support for something shifts responsibility to users of the thing that was switched off.
Switching *to* something means that the maintainers of the package (such as me) have to take responsibility for it.
This is especially important since Ceph is a distributed storage system where a minor bug can lead to massive data loss, given that Ceph clusters have a tendency to be 100TiB and larger (higher Pebibyte ranges aren't unusual).
I hope this also answers your question of what Ceph is, quoted further down.

With this distinction in mind, changes to the Ceph packages should be done very carefully, even on the unstable channels.

Also note that [Python 3.11 is still supported upstream until October 2027](https://devguide.python.org/versions/).
While the NixOS support timeline may vary, saying it "isn't realistically supported anyway" is a bit misleading especially given the glacial pace at which some software development happens.
For reference, Ceph Squid (current) [still](https://github.com/NixOS/nixpkgs/blob/9a094440e02a699be5c57453a092a8baf569bdad/pkgs/tools/filesystems/ceph/default.nix#L228) [has](https://github.com/NixOS/nixpkgs/blob/9a094440e02a699be5c57453a092a8baf569bdad/pkgs/tools/filesystems/ceph/default.nix#L229) [several](https://github.com/NixOS/nixpkgs/blob/9a094440e02a699be5c57453a092a8baf569bdad/pkgs/tools/filesystems/ceph/default.nix#L276) [pieces](https://github.com/NixOS/nixpkgs/blob/9a094440e02a699be5c57453a092a8baf569bdad/pkgs/tools/filesystems/ceph/default.nix#L293) [of](https://github.com/NixOS/nixpkgs/blob/9a094440e02a699be5c57453a092a8baf569bdad/pkgs/tools/filesystems/ceph/default.nix#L36-L38) [code](https://github.com/NixOS/nixpkgs/blob/9a094440e02a699be5c57453a092a8baf569bdad/pkgs/tools/filesystems/ceph/default.nix#L371-L377) in nixpkgs which indicate technical debt.
Dismissing these outright proves problematic in practice.

> at this point, I'd send a PR myself, but I really don't want to take responsibility for ceph (I don't even know what it is even after looking at the website). But sure, point taken about the dev vs prod releases.

If you do not need Ceph in your case you can technically add an overlay removing Ceph from your systems[^overlay], or send a PR which disables Ceph integration in more widely used packages by default by splitting those into Ceph and non-Ceph versions (though the package I've seen most often pull in Ceph is *samba4Full* which has the suffix "Full" so it's kind of supposed to be in there).

> and also, literally what I said lol

You may have said that in the OP, however you did not [literally](https://en.wiktionary.org/wiki/literally) phrase it as such in the comment I quoted.
On a personal note, if a comment does not further the issue at hand it is often more useful to the discussion to not make that comment to keep the history concise, making it easier for someone to read up on the issue without having to aggregate the state by incrementally reading through all of it, rather than reading one summary providing all the context.

> and that was linked above by djds

I was aware of that, and I repeated it to summarise the entire issue while also specifically pinging one of the other maintainers asking for their thoughts on it without requiring them to read the entire thread.
See my remark above on the art of concise issue comments to explain why this was useful here.

[^overlay]: unless I'm mistaken the following overlay should be enough: `(_: _: { ceph = null; ceph-client = null; })`, however I'm not sure whether packages like *qemu_full* are happy with that overlay.
