From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keeperrl: alpha34 -> 1.0-hotfix-19; refactor
Date: Fri, 10 Apr 2026 19:06:48 +0000
Message-ID: <502113.rc3066246415@nixpkgs.nixlore.dev>
In-Reply-To: <502113.rc3066213684@nixpkgs.nixlore.dev>
References: <502113@nixpkgs.nixlore.dev> <502113.rc3066213684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502113#discussion_r3066246415
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keeperrl/package.nix b/pkgs/by-name/ke/keeperrl/package.nix
> @@ -2,104 +2,186 @@
> [...]
> +    postPatch = ''
> +      rm gen_version.sh # already ran in postCheckout
> +      rm check_serial.sh # rev: command not found; does not seem to be useful anyway
> +
> +      substituteInPlace CMakeLists.txt --replace-fail \
> +        ' -fuse-ld=lld -L /usr/local/lib -Wl,-rpath=. -Wl,--gdb-index' ""
> +    ''
> +    + lib.optionalString stdenv.hostPlatform.isDarwin ''

It is fine. Thanks to `--replace-fail`, if the build succeeds on macOS (using nixpkgs-review-gha), then it does not need to be updated.
