From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Add millennium package
Date: Wed, 04 Feb 2026 21:18:07 +0000
Message-ID: <487045.rc2766015924@nixpkgs.nixlore.dev>
In-Reply-To: <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
References: <487045@nixpkgs.nixlore.dev> <487045.patch.e8c64222118d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487045#discussion_r2766015924
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mi/millennium/millennium-32.nix b/pkgs/by-name/mi/millennium/millennium-32.nix
> @@ -0,0 +1,142 @@
> [...]
> +    description = "32-bit Millennium Library for interfacing with the 32-bit Steam frontend";
> +
> +    maintainers = with lib.maintainers; [
> +      trivaris
> +    ];
> +
> +    platforms = [
> +      "i686-linux"

The platforms metadata lists "i686-linux" but the package is built using pkgsi686Linux.stdenv, which cross-compiles i686 binaries on x86_64-linux. The package will actually only build on x86_64-linux hosts, not on native i686-linux systems. Consider changing the platforms to ["x86_64-linux"] to accurately reflect the supported build platforms, matching the other package files in this PR.
```suggestion
      "x86_64-linux"
```
