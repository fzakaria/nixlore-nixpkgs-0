From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 05 Apr 2026 21:05:06 +0000
Message-ID: <506150.rc3037354938@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3037334860@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3037334860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3037354938
X-GitHub-Login: yzhou216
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

It doesn't do an exact match, but only greps the version string.  Often times, that's enough to ensure the correct version.
