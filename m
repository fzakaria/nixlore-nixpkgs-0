From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Wed, 15 Jul 2026 13:19:07 +0000
Message-ID: <542206.c4981028080@nixpkgs.nixlore.dev>
In-Reply-To: <542206@nixpkgs.nixlore.dev>
References: <542206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/542206#issuecomment-4981028080
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The underlying issue is that [*arrow-cpp* removed its own span implementation in favour of *stdlib*](https://redirect.github.com/apache/arrow/pull/49492) which of course causes the Ceph code using at the very least the header for the spans to fail.
I haven't found an upstream PR for fixing this at time of writing, and neither does the [Ceph AUR](https://aur.archlinux.org/ceph.git).

Personally I don't use any of the Arrow functionality (i.e. *s3select*) so I'm not really invested enough to go write code for this.
I think @nh2 would agree that grabbing the 24.0.0 Arrow and vendoring it for Ceph would be the easiest solution with the least friction?
