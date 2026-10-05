From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests.syncthing*: miscellaneous tidying
Date: Mon, 05 Oct 2026 11:20:06 +0000
Message-ID: <568245.rc4183403205@nixpkgs.nixlore.dev>
In-Reply-To: <568245.rc4135415391@nixpkgs.nixlore.dev>
References: <568245@nixpkgs.nixlore.dev> <568245.rc4135415391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245#discussion_r4183403205
X-GitHub-Login: tfc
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

`rec` in small contexts like this one here is completely harmless.
But we teach hundreds of people nix & nixos per year and see how bad `rec` patterns age in large nix expressions where they get much more unwieldy.
Ideally, people would stop using it and produce less examples where people copy & paste from.

Again, this is only a polite ask, not a merge blocker.
