From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gccNGPackages.libstdcxx: stop silently dropping `std::stacktrace`
Date: Sun, 16 Aug 2026 01:19:42 +0000
Message-ID: <552489.rc3790665750@nixpkgs.nixlore.dev>
In-Reply-To: <552489.patch.2a1d427bd9d8@nixpkgs.nixlore.dev>
References: <552489@nixpkgs.nixlore.dev> <552489.patch.2a1d427bd9d8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552489#discussion_r3790665750
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libbacktrace/package.nix b/pkgs/by-name/li/libbacktrace/package.nix
> @@ -8,6 +11,33 @@
> [...]
> +  #
> +  # I would rather this bootstrapping detail not leak into the `package.nix`,
> +  # but I don't see another solution available since all-package.nix overrides
> +  # of "by-name" packages are no longer allowed.
> +  #
> +  # TODO: hoist this back out to a `stdenvNoCXX` in `all-packages.nix`,
> +  # where the next package needing a hosted-but-C++-free compiler can
> +  # share it. `nixpkgs-vet` blocks that today: it wants `strictDeps` and

Its okay to bypass ci in such cases, much cleaner than what we have here
