From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sat, 30 May 2026 21:44:44 +0000
Message-ID: <509450.rc3329363907@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3329320126@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3329320126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3329363907
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -375,6 +376,119 @@ rec {
> [...]
> +        ) versions}
> +
> +        Note that you do **not** need to change {option}`system.stateVersion`
> +        in order to update this option. {option}`system.stateVersion` only
> +        determines the default value of this option. Most users should not
> +        change {option}`system.stateVersion` at all.
> +      '';
> +      default = findFirstIndex (lib.versionOlder config.system.stateVersion) maxVal versions;

I didn't consider putting this in `utils`, and that might be the best answer.

Moving the `config.system.` prefix to use sites doesn't fully resolve the layer violation, as the documentation string generated also refers to `system.stateVersion`. This function is, in concept even if not in implementation, coupled to that option. And attempting to partially decouple it in this way has the consequence that it's harder to grep modules for remaining uses of `stateVersion`, or implement a ratchet, in addition to the minor convenience cost. So I'm reluctant to make that change for those reasons. What do you think?
