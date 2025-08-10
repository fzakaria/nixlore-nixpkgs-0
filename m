From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flameshot: 12.1.0-unstable-2025-05-04 -> 13.0.1
Date: Sun, 10 Aug 2025 15:13:42 +0000
Message-ID: <431307.rc2265326466@nixpkgs.nixlore.dev>
In-Reply-To: <431307.patch.61d57f8bb49d@nixpkgs.nixlore.dev>
References: <431307@nixpkgs.nixlore.dev> <431307.patch.61d57f8bb49d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431307#discussion_r2265326466
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qhotkey/default.nix b/pkgs/development/libraries/qhotkey/default.nix
> @@ -0,0 +1,44 @@
> +{
> +  stdenv,
> +  lib,
> +  fetchFromGitHub,
> +  cmake,
> +  qtbase,
> +  qtx11extras ? lib.versions.major qtbase.version == "5",

```suggestion
  qtx11extras,
```
your line turned a derivation into a boolean, because it sets the default value, not "to use or not to use". there's no overhead in an unused recipe's top arg, so having this condition on line 33 is more than enough
