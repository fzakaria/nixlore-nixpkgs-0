From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: 0.1.2 -> 1.0.0
Date: Thu, 19 Feb 2026 23:49:00 +0000
Message-ID: <489528.rc2830690260@nixpkgs.nixlore.dev>
In-Reply-To: <489528.patch.b1c4304dfef3@nixpkgs.nixlore.dev>
References: <489528@nixpkgs.nixlore.dev> <489528.patch.b1c4304dfef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489528#discussion_r2830690260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comodoro/package.nix b/pkgs/by-name/co/comodoro/package.nix
> @@ -1,55 +1,105 @@
> [...]
> +  dbus' = dbus.overrideAttrs (old: {
> +    env = (old.env or { }) // {
> +      NIX_CFLAGS_COMPILE =
> +        (old.env.NIX_CFLAGS_COMPILE or "")
> +        # required for D-Bus on Linux AArch64
> +        + lib.optionalString (isLinux && isAarch64) " -mno-outline-atomics";
> +    };
> +  });

When using in rust? I am pretty sure it normally works out of the box for aarch64-linux.
