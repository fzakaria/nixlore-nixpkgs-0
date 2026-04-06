From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Mon, 06 Apr 2026 11:32:30 +0000
Message-ID: <506150.rc3039217979@nixpkgs.nixlore.dev>
In-Reply-To: <506150.rc3037334860@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.rc3037334860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3039217979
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

UPD: to make `versionCheckHook` work with a wrapped executable on Linux, I implemented an `addChecksAndTest` wrapper where I defined all the relevant attributes. This wrapper is then applied to either the wrapped or unwrapped executable.

I must admit the code is now way too complex because of this dynamic linking issue.

I wish Mathworks would simply distribute a statically linked binary, as long as they ship the libraries anyway.
