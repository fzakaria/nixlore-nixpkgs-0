From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 19 Apr 2026 23:10:46 +0000
Message-ID: <509450.rc3107657176@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3107561519@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3107561519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107657176
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -375,6 +376,94 @@ rec {
> [...]
> +    ```
> +
> +    The migration instructions will be included in the NixOS documentation
> +    for this option.
> +
> +    When using this function, don't forget to add the option's value to
> +    `system.moduleStateVersions."your.module.stateVersion"` when your module is
> +    enabled.

You two might be talking past each other? I think Ben's ‘always being included’ is as opposed to filtering out the max value for each option, and Jeff's ‘always including it’ is as opposed to gating it behind `lib.mkIf cfg.enable`.

Anyway, yeah, for the use case I described above of using `system.moduleStateVersions` to generate a complete snapshot of `system.stateVersion` effects, I think it needs to be inclusive in the first sense; and for that snapshot to be useful to humans who are considering migrating things, it needs not to be inclusive in the second sense.
