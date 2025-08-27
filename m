From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Wed, 27 Aug 2025 12:35:17 +0000
Message-ID: <436676.rc2303799534@nixpkgs.nixlore.dev>
In-Reply-To: <436676.patch.7a7ffbfd6604@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.patch.7a7ffbfd6604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2303799534
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/piliplus/package.nix b/pkgs/by-name/pi/piliplus/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +
> +    # Disable update check.
> +    postPatch = ''
> +      substituteInPlace lib/utils/update.dart \
> +        --replace-fail "if (kDebugMode) " ""
> +    '';
> +
> +    pubspecLock = lib.importJSON ./pubspec.lock.json;

Future: because this is part of evaluation, it _has_ to be part of Nixpkgs repo; we should consider how to move this lockfile to a fixed-output derivation, like Cargo dependencies or the vendored Go dependencies or many others, and thereby enable moving it out of Nixpkgs.
