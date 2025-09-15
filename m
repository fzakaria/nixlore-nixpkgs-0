From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Mon, 15 Sep 2025 01:20:59 +0000
Message-ID: <442652.c3290170676@nixpkgs.nixlore.dev>
In-Reply-To: <442652@nixpkgs.nixlore.dev>
References: <442652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/442652#issuecomment-3290170676
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why wouldn't it be a "real release"? There's a tarball on their own servers and a release tag on the gh repo. They definitely took a couple weeks to announce 19.2.3 on their blog, so it seems like they do that manually and it's not tied to the releases.

As far as I know the [official documentation on releases](https://docs.ceph.com/en/latest/releases/) is authoritative on this.
Ceph is, if memory serves, using an odd-even versioning scheme; only releases with an even minor version[^releases] are actual releases, the rest is development.

[^releases]: 19.2.3 is a release, 19.0.0 is a release, 19.1.x is not.

> The error is _from_ `python311Packages.tkinter`. I recommended we switch off python 3.11.

It'd be less of a "switch off 3.11" rather than a ["switch to 3.12"](https://github.com/NixOS/nixpkgs/blob/9a094440e02a699be5c57453a092a8baf569bdad/pkgs/tools/filesystems/ceph/default.nix#L63).
However given that we're talking about the unstable release channel as well as [a Python version supported upstream by 19.2.3](https://github.com/ceph/ceph/blob/c92aebb279828e9c3c1f5d24613efca272649e62/do_cmake.sh#L23) I think it'd be generally reasonable to do so with appropriate testing of course.
NB: [*tkinter* does build properly for 3.12](https://hydra.nixos.org/job/nixpkgs/trunk/python312Packages.tkinter.x86_64-linux).


@nh2: thoughts[^absent] on this?

[^absent]: aside: I'm currently pretty much inactive, however if you want input from me feel free to @ me
