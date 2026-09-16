From: "jfly" <jfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/qemu-vm: add option to set shared directory cache policy
Date: Wed, 16 Sep 2026 15:26:02 +0000
Message-ID: <563922.rc4027745430@nixpkgs.nixlore.dev>
In-Reply-To: <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
References: <563922@nixpkgs.nixlore.dev> <563922.patch.159ea64de640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563922#discussion_r4027745430
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -585,6 +585,23 @@ in
> [...]
> +          options.cache = mkOption {
> +            type = types.enum [
> +              "auto"
> +              "always"
> +              "metadata"
> +              "never"
> +            ];
> +            default = "always";

This feels like a questionable default to me. Upstream's default for this seems to be "auto". I suspect we used `cache=always` as a performance benefit for the readonly /nix/store mount.

Suggestion: change the default here to "auto", matching upstream. Update our existing useage(s) of this to explicitly set `cache = "always"` where appropriate. I think there are currently only 3:

- Two shared directories for tests which probably should *not* use `always`
- The readonly mount of the /nix/store, which should probably continue to use "always". (I'm not sure this mount is always readonly, so perhaps the caching logic should be more nuanced.)
