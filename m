From: "Feyorsh" <Feyorsh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xquartz: Fix (nontrusted) X forwarding and crashloop
Date: Wed, 17 Jun 2026 00:53:33 +0000
Message-ID: <532397.c4724923841@nixpkgs.nixlore.dev>
In-Reply-To: <532397@nixpkgs.nixlore.dev>
References: <532397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532397#issuecomment-4724923841
X-GitHub-Login: Feyorsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the fake flexible array problem with `sockaddr` is [well known](https://lwn.net/Articles/997094/).
My thought was that just because there aren't _currently_ crashes on Linux, glibc could change the behavior of `-D_FORTIFY_SOURCE=2` in such a way that causes a crash, but given the compiler developers are well aware of problematic structs like `sockaddr` I think that's very unlikely (`sockaddr` is properly [annotated](https://github.com/apple-oss-distributions/xnu/blob/f6217f891ac0bb64f3d375211650a4c1ff8ca1ea/bsd/sys/socket.h#L447-L452) in Apple's libc... maybe the false buffer overrun crash is caused by a mismatch between Apple's version of Clang and LLVM Clang? That would also explain why there are no reports in XQuartz upstream describing the issue I have, but I was able to repro it on two different machines, one of which was a fresh install).
Agreed that `hardeningDisable` should be gated to Darwin as this is a (Darwin) libc implementation-specific issue.

I don't know what you meant when you suggested patching, but we can't patch libSystem so I think the only resolution is to turn off the `strictflexarrays1` mitigation (we could technically patch the [call to `strlcpy`](https://gitlab.freedesktop.org/xorg/lib/libxtrans/-/blob/master/Xtranssock.c?ref_type=heads#L538) in xtrans with a non-libc version, but I think that approach is fraught with peril and generally a bad idea).

Also cc @booxter for XQuartz review
