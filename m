From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/wrappers: verify that capabilities strings are valid
Date: Mon, 27 Jul 2026 08:22:12 +0000
Message-ID: <502310.rc3655490752@nixpkgs.nixlore.dev>
In-Reply-To: <502310.patch.6b93582064b5@nixpkgs.nixlore.dev>
References: <502310@nixpkgs.nixlore.dev> <502310.patch.6b93582064b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502310#discussion_r3655490752
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -386,6 +386,20 @@ in
>              fi
>            done
>  
> +          ${lib.toShellVar "capabilities" (lib.mapAttrs (n: v: v.capabilities) wrappers)}

I wonder... currently this checks a bunch of capabilities multiple times. Could `unique` make sense? Problem with that becomes attribution to a specific wrapper, so logging the problematic wrapper becomes harder, so maybe duplicates here are fine and we can accept the (ideally small) penalty on performance. Feel free to dismiss.
