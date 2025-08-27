From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Wed, 27 Aug 2025 12:53:03 +0000
Message-ID: <436676.rc2303844743@nixpkgs.nixlore.dev>
In-Reply-To: <436676.rc2303799534@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.rc2303799534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2303844743
X-GitHub-Login: ghost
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

Currently, some dependencies need to be overridden. https://github.com/NixOS/nixpkgs/tree/master/pkgs/development/compilers/dart/package-source-builders
