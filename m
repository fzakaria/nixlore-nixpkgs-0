From: "bmillwood" <bmillwood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 19 Apr 2026 21:49:52 +0000
Message-ID: <509450.rc3107561519@nixpkgs.nixlore.dev>
In-Reply-To: <509450.r4136583877@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.r4136583877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107561519
X-GitHub-Login: bmillwood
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

my initial intuition was that I only care about finding out about my modules that are on a non-latest version, and potentially you could only include your version if there were pending migrations to do, but I think on reflection that always being included is simpler, and users can do the filtering with a bit of nix code if necessary.
