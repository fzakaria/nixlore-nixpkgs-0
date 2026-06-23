From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Allow meta.problems while preventing internal use of certain kinds
Date: Tue, 23 Jun 2026 19:41:59 +0000
Message-ID: <533376.rc3462474003@nixpkgs.nixlore.dev>
In-Reply-To: <533376.patch.a90d993610ce@nixpkgs.nixlore.dev>
References: <533376@nixpkgs.nixlore.dev> <533376.patch.a90d993610ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533376#discussion_r3462474003
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/stage.nix b/pkgs/top-level/stage.nix
> @@ -309,6 +309,30 @@ let
> [...]
> +      }
> +      // lib.updateManyAttrsByPath (map (
> +        { attrPath, reason }:
> +        {
> +          path = attrPath;
> +          update =
> +            _:
> +            abort "${lib.concatStringsSep "." attrPath} is disallowed from being used within Nixpkgs${

Using `throw` instead of `abort` would allow a package to `tryEval` an input that it is unsure whether it is allowed internally.

E.g. if a particular package keeps flip-flopping between "allowed" and "disallowed".

IDK whether we actually want that, so I'm mostly commenting to spark discussion.
