From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceph: fix
Date: Sun, 09 Aug 2026 19:08:24 +0000
Message-ID: <548582.rc3744914705@nixpkgs.nixlore.dev>
In-Reply-To: <548582.patch.d837703765d5@nixpkgs.nixlore.dev>
References: <548582@nixpkgs.nixlore.dev> <548582.patch.d837703765d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548582#discussion_r3744914705
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cython/0.nix b/pkgs/development/python-modules/cython/0.nix
> @@ -98,9 +107,9 @@ buildPythonPackage rec {
>    setupHook = ./setup-hook.sh;
>  
>    meta = {
> -    changelog = "https://github.com/cython/cython/blob/${version}/CHANGES.rst";
> +    changelog = "https://github.com/cython/cython/blob/${finalAttrs.src.tag}/CHANGES.rst";

Not sur if this is good; if somebody overrides this from a src `tag` declaration to e.g. `rev` for a commit, this will fail to eval.

That seems worse than making a wrong link.
