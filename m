From: "shymega" <shymega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildgrid: init at 0.8.11
Date: Mon, 28 Sep 2026 18:02:05 +0000
Message-ID: <528618.rc4125440646@nixpkgs.nixlore.dev>
In-Reply-To: <528618.rc4122471200@nixpkgs.nixlore.dev>
References: <528618@nixpkgs.nixlore.dev> <528618.rc4122471200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528618#discussion_r4125440646
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/bu/buildgrid/package.nix b/pkgs/by-name/bu/buildgrid/package.nix
> @@ -0,0 +1,199 @@
> [...]
> +      tag = "REL_${lib.replaceStrings [ "." ] [ "_" ] version}";
> +      hash = "sha256-F40bJ7TYFK2dVkDJGGxl7XV46fKmjwvUYYulcwGL6hk=";
> +    };
> +    patches = [ ];
> +
> +    doCheck = false;
> +    doInstallCheck = false;
> +  });

Dropped the `overrideAttrs` version pin here — now using the `pycurl` and `lark` versions already in nixpkgs. Since upstream's wheel metadata still requires the old `lark-parser` name, added `pythonRemoveDeps = [ "lark-parser" ]` to reconcile it rather than pinning.
