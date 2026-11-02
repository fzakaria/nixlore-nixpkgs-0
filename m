From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [release-26.05] canaille: mark as broken, make module compatible with overriding from nixos-unstable
Date: Mon, 02 Nov 2026 12:02:04 +0000
Message-ID: <581947.rc4442133529@nixpkgs.nixlore.dev>
In-Reply-To: <581947.patch.76aedfc2953e@nixpkgs.nixlore.dev>
References: <581947@nixpkgs.nixlore.dev> <581947.patch.76aedfc2953e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581947#discussion_r4442133529
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ca/canaille/package.nix b/pkgs/by-name/ca/canaille/package.nix
> @@ -177,6 +177,10 @@ python.pkgs.buildPythonApplication rec {
>      platforms = lib.platforms.linux;
>      maintainers = with lib.maintainers; [ erictapen ];
>      mainProgram = "canaille";
> +    # Canaille 0.2.7 is incompatible with authlib 1.9.1 (which was backported
> +    # for security reasons), but we can't update Canaille either since it
> +    # would require backporting too many changes to python3Packages.
> +    broken = true;

Should we not use a problem handler to show this as a string error?
