From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 23 Mar 2026 04:46:57 +0000
Message-ID: <494583.rc2972812362@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc2972440161@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc2972440161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r2972812362
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/scope.nix b/pkgs/by-name/ce/ceph/scope.nix
> @@ -0,0 +1,27 @@
> +{ lib, pkgs }:
> +
> +lib.makeScope pkgs.newScope (self: {

I'll level with you; I have no idea how any of the special scoping things work.
If there is some in-depth documentation for any of that I'd be happy to hear about it though (or I dunno, a blog post or something).
All I know is what's used in here (and I'm not certain about the mechanics), or using `.extend` to provide an entire overlay.
The overlay seems too much for this, and I'm worried about the *1000 instances of nixpkgs* essentially, but it *might* solve cross-compilation things, but something more close to what's used within *nixpkgs* would be preferable of course.
I think I remember package sets like *perlPackages* using `makeScopeWithSplicing'` so that may be the right way to go then.
