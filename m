From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sudo-rs: 0.2.10 -> 0.2.11
Date: Wed, 17 Dec 2025 10:24:45 +0000
Message-ID: <471468.rc2626464708@nixpkgs.nixlore.dev>
In-Reply-To: <471468.rc2625140688@nixpkgs.nixlore.dev>
References: <471468@nixpkgs.nixlore.dev> <471468.rc2625140688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471468#discussion_r2626464708
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/su/sudo-rs/package.nix b/pkgs/by-name/su/sudo-rs/package.nix
> @@ -7,29 +7,28 @@
> [...]
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
>    buildInputs = [ pam ];
>  
>    postPatch = ''
> -    substituteInPlace build.rs \
> -      --replace-fail "/usr/share/zoneinfo" "${tzdata}/share/zoneinfo"

So the issue is that during the build, in the build sandbox, store paths are owned by the user doing the build, and not by root, which causes sudo-rs to reject the zoneinfo path. This won't happen when using the package on an actual system though, since there the files will actually be owned by root. So disabling the test is probably the right call.

We might still want to use the tzdata path though, instead of `/etc/zoneinfo` in order for the package to also work on non-NixOS systems (like people using nix on other distros), but that's not bloking for this PR.
