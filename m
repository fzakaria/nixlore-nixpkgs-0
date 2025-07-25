From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Fri, 25 Jul 2025 13:07:18 +0000
Message-ID: <426401.c3117744901@nixpkgs.nixlore.dev>
In-Reply-To: <426401@nixpkgs.nixlore.dev>
References: <426401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/426401#issuecomment-3117744901
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So maybe I can specify it explicitly, trying that now:

Personal opinion: if the in-tree snappy breaks Ceph then we should fix the in-tree snappy such that our entire tree works properly without duplicating versions of it.
Especially given [there was some code in there before that PR that explicitly mentions compatibility with Ceph](https://github.com/NixOS/nixpkgs/pull/406663/files).

---

Anyway, I got sick of having the ceph and arrow builds constantly GC'd and was too lazy for symlinks so I [threw ceph and its tests from my branch into my Hydra](https://hydra.cloud.bsocat.net/eval/430321) (so they sit in my cache now too).
Hope that helps to get a canonical source for "does it build".
(*Edit*: it's still fetching the dependencies from the official cache, so it's not showing any running builds, it'll pop up soon, dw)

If there are any other branches I should add alongside mine, let me know, that machine is largely idle anyway and I can afford the storage for a few copies of ceph.
