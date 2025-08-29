From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/memos: init module
Date: Fri, 29 Aug 2025 20:01:28 +0000
Message-ID: <426687.rc2311065399@nixpkgs.nixlore.dev>
In-Reply-To: <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
References: <426687@nixpkgs.nixlore.dev> <426687.patch.ad0a9957f583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426687#discussion_r2311065399
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/memos.nix b/nixos/modules/services/misc/memos.nix
> @@ -0,0 +1,175 @@
> [...]
> +  lib,
> +  ...
> +}:
> +let
> +  cfg = config.services.memos;
> +in
> +{
> +  options.services.memos = with lib; {

Please drop unessessary `with lib` usage, as per https://github.com/NixOS/nixpkgs/issues/208242 and https://nix.dev/guides/best-practices#with-scopes.

It's fine to use something like `inherit (lib) mkOption types;` in the above let block, if the `lib` repetition is too much for you. Although IMO it's fine to just type out (e.g.) `lib.mkOption` each time 😉
