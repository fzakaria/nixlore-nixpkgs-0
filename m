From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sun, 19 Apr 2026 22:37:56 +0000
Message-ID: <509450.rc3107617092@nixpkgs.nixlore.dev>
In-Reply-To: <509450.rc3107553226@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.rc3107553226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3107617092
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/options.nix b/lib/options.nix
> @@ -375,6 +376,94 @@ rec {
> [...]
> +    simplest thing to do is to have NixOS systems with a `system.stateVersion`
> +    older than 26.05 use the old location for the data, and have newer systems
> +    use the new location.
> +
> +    This function defines an int-valued option that increments for each such
> +    change. In the above example, on systems where `system.stateVersion` is
> +    older than 26.05, the default value of this option will be 0. On newer
> +    systems, the default value will be 1.

One of the major goals here is to be able to tell by manual inspection of `system.moduleStateVersions` which modules require migration. In the current implementation you determine that by whether the integer changes when you evaluate with different `system.stateVersion` settings. The identity mapping prevents that process.
