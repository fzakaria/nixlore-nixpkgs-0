From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix: init buildMachines
Date: Wed, 01 Jul 2026 15:23:09 +0000
Message-ID: <537162.rc3507132260@nixpkgs.nixlore.dev>
In-Reply-To: <537162.rc3506104852@nixpkgs.nixlore.dev>
References: <537162@nixpkgs.nixlore.dev> <537162.rc3506104852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537162#discussion_r3507132260
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/lix-remote-build.nix b/nixos/modules/config/lix-remote-build.nix
> @@ -0,0 +1,211 @@
> [...]
> +                      The system types the build machine can execute derivations on.
> +                      Either this attribute or {var}`system` must be
> +                      present, where {var}`system` takes precedence if
> +                      both are set.
> +                    '';
> +                  };
> +                  ssh-key = mkOption {
> +                    type = types.nullOr types.str;

Why would the ssh key not be a store path?
Yes, for regular keys, this would be a security concern (nix store is world readable), but hardware backed keys (ed-25519-sk) are just handles to a key file and thus not secret. What is wrong with just `lib.types.path` ?

Yes, yes, i am aware the description says something else. Imo this is very silly in the first place.
