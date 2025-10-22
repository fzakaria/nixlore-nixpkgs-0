From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] various: fix meta.position
Date: Wed, 22 Oct 2025 19:56:55 +0000
Message-ID: <454659.rc2453204448@nixpkgs.nixlore.dev>
In-Reply-To: <454659.patch.08b5cabfe4ef@nixpkgs.nixlore.dev>
References: <454659@nixpkgs.nixlore.dev> <454659.patch.08b5cabfe4ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454659#discussion_r2453204448
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/hadoop/default.nix b/pkgs/applications/networking/cluster/hadoop/default.nix
> @@ -144,6 +144,8 @@ let
>  
>        passthru = { inherit tests; };
>  
> +      # The recursiveUpdate below breaks default meta.position, so manually override it.
> +      pos = __curPos;

Does `pos` end up being passed to the underlying `builtins.derivation` call? If so that seems unnecessary; it should probably be `passthru.pos`.

Or have I misunderstood and `pos` is actually a special attr recognized by `mkDerivation`, which it uses internally when defining `meta.position`?
