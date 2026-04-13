From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] comodoro: 0.1.2 -> 1.0.0
Date: Mon, 13 Apr 2026 18:04:32 +0000
Message-ID: <489528.rc3074886328@nixpkgs.nixlore.dev>
In-Reply-To: <489528.rc2830690260@nixpkgs.nixlore.dev>
References: <489528@nixpkgs.nixlore.dev> <489528.rc2830690260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489528#discussion_r3074886328
X-GitHub-Login: soywod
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

Yes I had issues on aarch64, I can given it a try again and see.
