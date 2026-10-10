From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libtas: 1.4.6 -> 1.4.7
Date: Sat, 10 Oct 2026 00:51:36 +0000
Message-ID: <500402.rc4235708229@nixpkgs.nixlore.dev>
In-Reply-To: <500402.rc2940389721@nixpkgs.nixlore.dev>
References: <500402@nixpkgs.nixlore.dev> <500402.rc2940389721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500402#discussion_r4235708229
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libtas/package.nix b/pkgs/by-name/li/libtas/package.nix
> @@ -22,20 +24,23 @@
> [...]
> +    # Fix build with gcc15
> +    (fetchpatch2 {
> +      url = "https://github.com/clementgallet/libTAS/commit/9699b158c522cf778bcdf626d0520fdd0a8b83aa.patch?full_index=1";
> +      hash = "sha256-vM1f6rvKIFyzEGJ7k+b/Zp4gAv8u6mdDUD5evV+hCJU=";
>      })
> +    # Capabilities cannot be set in Nix derivations,
> +    # so the `setcap` invocation in the install hook must be removed.
> +    ./0001-remove-setcap-install-hook.patch

I don't think it has been a concern. Pretty sure I've never seen a nix package accommodating for non-NixOS users with respect to capabilities. It'll just have to be a prereq for the user to manually add the capability themselves.
