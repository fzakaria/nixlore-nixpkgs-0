From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: use lib.mkStateRevisionOption
Date: Sat, 30 May 2026 21:03:21 +0000
Message-ID: <509450.rc3329320126@nixpkgs.nixlore.dev>
In-Reply-To: <509450.r4395966365@nixpkgs.nixlore.dev>
References: <509450@nixpkgs.nixlore.dev> <509450.r4395966365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509450#discussion_r3329320126
X-GitHub-Login: roberth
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

This is a layer violation.
Since this is the only NixOS-specific line, I'd much prefer this less convenient but more general and architecturally regular variant:

```suggestion
      default = findFirstIndex (lib.versionOlder stateVersion) maxVal versions;
```

Alternatively this could be *moved to* or wrapped by a function in NixOS `utils`, but then it won't be accessible to other module system applications that use the same/similar patterns.
