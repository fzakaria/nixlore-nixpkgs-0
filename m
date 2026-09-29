From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixosTests.syncthing*: miscellaneous tidying
Date: Tue, 29 Sep 2026 15:43:00 +0000
Message-ID: <568245.rc4135415391@nixpkgs.nixlore.dev>
In-Reply-To: <568245.patch.53a4ff9dda04@nixpkgs.nixlore.dev>
References: <568245@nixpkgs.nixlore.dev> <568245.patch.53a4ff9dda04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568245#discussion_r4135415391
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

this is only a polite nitpick that shall not block this PR:

Can you please remove the `rec` and write `let c = ...; in { a = c; b = c; }` or similar instead, please?
