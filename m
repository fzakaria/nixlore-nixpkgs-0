From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ceph: 19.2.3 -> 20.2.1
Date: Mon, 23 Mar 2026 13:21:38 +0000
Message-ID: <494583.rc2974999889@nixpkgs.nixlore.dev>
In-Reply-To: <494583.rc2972440161@nixpkgs.nixlore.dev>
References: <494583@nixpkgs.nixlore.dev> <494583.rc2972440161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494583#discussion_r2974999889
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ce/ceph/scope.nix b/pkgs/by-name/ce/ceph/scope.nix
> @@ -0,0 +1,27 @@
> +{ lib, pkgs }:
> +
> +lib.makeScope pkgs.newScope (self: {

So, as you know, `makeScope` allows you to define a scope, which means you can create packages that depend on other packages within that scope. The problem is that `makeScope` is not splicing-aware, which means that if you put `ceph-boost` in the `nativeBuildInputs`, `buildInputs`, or `depsHostTarget`(for instance) of `ceph`, it will use the same stdenv for `ceph-boost` in every situation, with `buildPlatform` and `hostPlatform` always being the same. At least this is my understanding of it 😅
The `makeScopeWithSplicing'` function fixes this, but it's harder to use because you need to provide it with the spliced versions of the scope. This is always done in nixpkgs by using `generateSplicesForMkScope`, but for it to work, the scope must be accessible at the top-level (like `perlPackages` as you mentioned). Here, that is not possible, because the scope is not returned, only the `ceph` package (which is correct). I have a few guesses as to how to make it work, but nothing proven to work.
And, yes, `makeScopeWithSplicing'` really needs better documentation hahaha
In this situation, since cross-compilation for the main package is already broken, there's no problem with using `makeScope` while we try to figure out how and if we should use `makeScopeWithSplicing'`!
