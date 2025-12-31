From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jetbrains: split IDEs into separate nix files & reimplement update scripts
Date: Wed, 31 Dec 2025 12:05:13 +0000
Message-ID: <475183.rc2655305961@nixpkgs.nixlore.dev>
In-Reply-To: <475183.patch.55ca18efc6ef@nixpkgs.nixlore.dev>
References: <475183@nixpkgs.nixlore.dev> <475183.patch.55ca18efc6ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475183#discussion_r2655305961
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/builder/default.nix b/pkgs/applications/editors/jetbrains/builder/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    version
> +    buildNumber
> +    wmClass
> +    product
> +    productShort
> +    libdbm
> +    fsnotifier
> +    ;

Off-topic refactoring suggestion:

Instead of explicitly inheriting everything, use the `@args` and `removeAttrs args excludeDrvArgNames //` pattern. This will work well when migrating to `lib.extendMkDerivation`.

This will:
1. preserve attr position information (`inherit` counts as defining a new attribute, `//` counts as re-using the original attribute)
2. reframe the args from "explicit inclusion" to "explicit exclusion", which usually makes more sense; most things _should_ be passed through implicitly to mkDerivation. The `excludeDrvArgNames` list highlights any that are not.

(same applies in the base builders)
