From: "me-and" <me-and@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comlink 6: init at 1.0.3
Date: Fri, 27 Nov 2026 15:44:31 +0000
Message-ID: <588955.rc4721310082@nixpkgs.nixlore.dev>
In-Reply-To: <588955.patch.1c85a84d6626@nixpkgs.nixlore.dev>
References: <588955@nixpkgs.nixlore.dev> <588955.patch.1c85a84d6626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588955#discussion_r4721310082
X-GitHub-Login: me-and
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/commlink_6/package.nix b/pkgs/by-name/co/commlink_6/package.nix
> @@ -0,0 +1,160 @@
> [...]
> +    runHook preInstallCheck
> +
> +    test -x "$out/bin/commlink6-updater"
> +    test -e "$out/opt/commlink6-updater/bin/Commlink6 Updater"
> +    grep -q "${finalAttrs.version}" "$out/opt/commlink6-updater/lib/app/Commlink6 Updater.cfg"
> +
> +    runHook postInstallCheck
> +  '';

This seems an unusual set of things to test. Is there some particular reason to expect these files might not exist or that the version number would be incorrect?
