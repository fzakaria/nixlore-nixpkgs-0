From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 29 Oct 2026 00:35:24 +0000
Message-ID: <576414.c6484528574@nixpkgs.nixlore.dev>
In-Reply-To: <576414@nixpkgs.nixlore.dev>
References: <576414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/576414#issuecomment-6484528574
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It may have been fixed upstream, but it seemingly did not manage to get into the freshly released Ceph 21.2.0.
Personally I've had some not-so-great experiences with .0 Ceph releases, but unless the .1 release comes out in a few days, adding the workaround might still be necessary to support the new version.
In that sense I'd advocate for a vendored patch in nixpkgs which would properly fail to apply when the upstream changes hit, making it easy to remove (as opposed to carrying a silent noop forever).
That'll get the build going again, while being future-proof for at least the current latest version too.


On the matter of the new version, I've tried getting a patch working, but ultimately ran into a loop for the out and lib outputs as a unit file somehow managed to end up in the latter.
The patch is attached and in its current state does not work and has several issues, however maybe it can help someone else get stuff going.

- as per above the sed
- the expat workaround because I don't know my cmake
- the cmake verbosity
- maybe there's a better solution to rados failing with "No module named pip" than including pip
- finding an alternative solution to, or reporting the systemd unit dir thing back upstream

[ceph-21.2.0.patch](https://github.com/user-attachments/files/34106980/ceph-21.2.0.patch)
