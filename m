From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsoup_3: 3.6.6 -> 3.8.0
Date: Thu, 01 Oct 2026 19:02:49 +0000
Message-ID: <569023.c5938509623@nixpkgs.nixlore.dev>
In-Reply-To: <569023@nixpkgs.nixlore.dev>
References: <569023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569023#issuecomment-5938509623
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah, skimming the change log, the security fixes look like the changes with the most potential of breakage so even backporting the security fixes might still break something. Did you notice any libsoup-related changes in the other projects’ change logs? If not, we can be reasonably sure this does not break anything important.

Found one thing that is definitely related to recent libsoup changes: https://bugs.webkit.org/show_bug.cgi?id=324240, probably caused by https://gitlab.gnome.org/GNOME/libsoup/-/commit/1da839fcdd4ed03fe478380e42f621856e252e89 and related to CVE-2026-3633 ([work item](https://gitlab.gnome.org/GNOME/libsoup/-/work_items/484)).

The webkitgtk fix for this specifically is part of 2.54.0 (https://github.com/WebKit/WebKit/commit/ec5924faf56d648a79a4085161647ef33ad57dcd), so we should be good on that end. Generally, it doesn't seem to be _that_ common to pass dynamically constructed HTTP methods to the affected functions (although a GitHub search turns up a couple of results), and since it's a security fix, it's probably fine/intended to break passing invalid methods. What do you think?

Other than that, I didn't notice anything recent that seems related to libsoup changes. For reference, what I checked specifically:

- Searched for `soup` in [`gnome-build-meta-51.0.news`](https://download.gnome.org/sources/gnome-build-meta/51/gnome-build-meta-51.0.news) (51 updates libsoup from 3.6.6 to 3.7.3):
  - Only found changes in libsoup (of course) and changes in evolution-data-server (that don't seem to be related to libsoup changes)
- Searched for `soup` in the commit history of `libsoup_3`'s direct reverse dependencies within the GNOME ecosystem

The GNOME closure (default packages) builds fine on the head branch of this PR. Also did some basic testing of GNOME software that uses libsoup, didn't notice any problems.

> If some consumer defined the autocleanup themselves (conflicting symbols). But it does not look like anything on GitHub did that.

I also didn't find anything related to the affected function.

> So I would agree with backporting it as a whole. Just maybe let the release managers know we are doing that.

Sure, that's a good idea.
