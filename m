From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Mon, 06 Apr 2026 09:54:35 +0000
Message-ID: <506150.rc3038876314@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3037334860@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3037334860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3038876314
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,91 @@
> [...]
> +      touch $out
> +    '';
> +
> +    version = testers.testVersion {
> +      command = "mpm --version";
> +      package = finalPkg;
> +      version = "MATLAB Package Manager ${finalPkg.version} (${platformInfo.platform})";
> +    };

I've added `versionCheckHook`. It indeed does grep the version substring, which is very good to have during the installation, not just in the tests. This is a great addition, thank you.

However, I would like to verify that the derivation downloads the correct binary. Which is why I would be happy to keep the `testVersion` test alongside `versionCheckHook`
