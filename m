From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] piliplus: init at 1.1.4.1
Date: Wed, 27 Aug 2025 13:00:22 +0000
Message-ID: <436676.rc2303862476@nixpkgs.nixlore.dev>
In-Reply-To: <436676.rc2303799534@nixpkgs.nixlore.dev>
References: <436676@nixpkgs.nixlore.dev> <436676.rc2303799534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436676#discussion_r2303862476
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

Yes, my future-oriented comment is about whether that override happens at Nix evaluation time instead of build time. Today, it is at Nix evaluation time (`lib.importJSON` pulls the lockfile into the Nix evaluation!)
