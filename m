From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-otcextensions: init at 0.32.29
Date: Sun, 08 Mar 2026 17:52:48 +0000
Message-ID: <484546.rc2902192326@nixpkgs.nixlore.dev>
In-Reply-To: <484546.rc2741659190@nixpkgs.nixlore.dev>
References: <484546@nixpkgs.nixlore.dev> <484546.rc2741659190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484546#discussion_r2902192326
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-otcextensions/default.nix b/pkgs/development/python-modules/python-otcextensions/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +      disabledTests = [
> +        # Requires networking
> +        "otcextensions.tests.unit.test_stats"
> +      ];
> +    in
> +    ''
> +      runHook preCheck
> +      stestr run -e ${writeText "disabled-tests" (lib.concatStringsSep "\n" disabledTests)}

Thanks for the review. I migrated to `stestrCheckHook`
