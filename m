From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Fri, 20 Mar 2026 04:11:31 +0000
Message-ID: <494583.c4095366963@nixpkgs.nixlore.dev>
In-Reply-To: <494583@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#issuecomment-4095366963
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> If anyone can find some solid info on why _multiprocessing_ wasn't used, please let me know.

Okay.… so after a half-hearted rewrite of the entire PyO3 workaround I have stumbled across what I assume to be the reason it wasn't used; the code interacting with *libpython3* as shipped upstream has a bug that prevents Python from finding its own interpreter, thereby breaking - among other things - *sys.interpreter* and the forking used by *multiprocessing*.
Specifically [the code passing the path used for this purpose](https://github.com/ceph/ceph/blob/5bb3278730741031382ca9c3dc9d221a942e06a2/src/mgr/PyModuleRegistry.cc#L70-L71) uses a [custom macro to convert a regular string to a wide string](https://github.com/ceph/ceph/blob/5bb3278730741031382ca9c3dc9d221a942e06a2/src/mgr/PyModuleRegistry.cc#L49).
As far as I can tell this macro actually creates a new wide string with the content being the name of the macro, rather than the content.
Since Python does offer *PyConfig_SetBytesString* which uses a non-wide string, this entire macro can be dropped and all of a sudden *multiprocessing* works.

Anyway, with this I created a smaller patch which passes the tests while I also try to convince upstream to use multiprocessing instead (something which on my end also passes the tests).
The last push includes that smaller patch, plus another rebase for good measure.
If anyone else finds anything that doesn't work in regards to that python interpreter issue, please let me know.
I'd much prefer to fix this on the Ceph side given the bug in question is an actual bug.

Wrapping *ceph-mgr* for access to *radosgw-admin* seemed reasonable (tests are currently running, will push in a bit) since the code there doesn't have anything that looks 'fixable'.
The other thing literally had logic to take care of things which was bugged and thus not used so that's fine IMHO.
Plus we're only wrapping it to know its own package, thus not duplicating a dependency which should be there on a different level.
