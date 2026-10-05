From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests.syncthing*: miscellaneous tidying
Date: Mon, 05 Oct 2026 11:15:48 +0000
Message-ID: <568245.rc4183372255@nixpkgs.nixlore.dev>
In-Reply-To: <568245.rc4135415391@nixpkgs.nixlore.dev>
References: <568245@nixpkgs.nixlore.dev> <568245.rc4135415391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245#discussion_r4183372255
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/syncthing/main.nix b/nixos/tests/syncthing/main.nix
> @@ -1,10 +1,13 @@
> [...]
> +  meta.maintainers = with lib.maintainers; [
> +    chkno
> +    me-and
> +  ];
>  
> -  nodes = rec {
> -    a = {
> +  containers = rec {

I'm just checking my implementation of that change doesn't actually change anything in the resultant instantiations.

For my own education: what's wrong with using `rec` here? I can understand why the `finalAttrs` approach is preferred in package definitions and similar, but it's not clear to me what the problem with `rec` is in this circumstance, where (to me) it seems to be just as clear that the two nodes have the same configuration but without requiring a `let` block.
