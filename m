From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] nixos/kopia: init module
Date: Mon, 20 Apr 2026 23:05:22 +0000
Message-ID: <494870.rc3114135100@nixpkgs.nixlore.dev>
In-Reply-To: <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev> <494870.patch.fc76e9d4f6bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870#discussion_r3114135100
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
> @@ -0,0 +1,273 @@
> [...]
> +  cfg = config.services.kopia;
> +  helpers = import ./helpers.nix { inherit lib; };
> +in
> +{
> +  options.services.kopia.backups = lib.mkOption {
> +    type = lib.types.attrsOf (
> +      lib.types.submodule {
> +        options.policy = {

If I'm understanding your schema correctly, this is roughly equivalent to kopias global policy, right?
You manually set this as the local/per-path policy of each nix-managed backup path.

This design means there's no way to set specific policies for individual backup paths (you might for example want to set a more granular retention on one directory, which this set up would not allow for)

I think it'd be nice to allow multiple policies

(see also my comment wrt. `policy import`, which would solve this with relatively minor complexity)
