From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ante: unstable-2023-12-18 -> 0-unstable-2025-07-12
Date: Tue, 19 Aug 2025 15:08:56 +0000
Message-ID: <434788.rc2285572589@nixpkgs.nixlore.dev>
In-Reply-To: <434788.rc2283174105@nixpkgs.nixlore.dev>
References: <434788@nixpkgs.nixlore.dev> <434788.rc2283174105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434788#discussion_r2285572589
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/ante/package.nix b/pkgs/by-name/an/ante/package.nix
> @@ -1,54 +1,70 @@
> [...]
> +    # Ante uses the default LLVM target, which because we currently
> +    # don’t include a Darwin version in the target seemingly defaults
> +    # to the host macOS version, which makes `ld(1)` warn about the
> +    # mismatching deployment targets, which breaks the tests.
> +    #
> +    # TODO: Remove this once it stops being necessary.
> +    export MACOSX_DEPLOYMENT_TARGET=$(sw_vers -productVersion)
> +  '';

Eh, rebuilds of most packages are cheap and a bunch of string concatenation in phases when you have multiple comment blocks is annoying. But I’ve done it anyway :)

I’ve adjusted the punctuation (also dropping the first comma as it is unnecessary and looks weird).
