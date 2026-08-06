From: "fugidev" <fugidev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sable-desktop: init at 1.21
Date: Thu, 06 Aug 2026 14:34:08 +0000
Message-ID: <548099.rc3729706741@nixpkgs.nixlore.dev>
In-Reply-To: <548099.patch.e51deffaafab@nixpkgs.nixlore.dev>
References: <548099@nixpkgs.nixlore.dev> <548099.patch.e51deffaafab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548099#discussion_r3729706741
X-GitHub-Login: fugidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sa/sable-desktop/package.nix b/pkgs/by-name/sa/sable-desktop/package.nix
> @@ -0,0 +1,176 @@
> [...]
> +    maintainers = with lib.maintainers; [
> +      toasteruwu
> +      lunar-seal
> +    ];
> +    license = [
> +      lib.licenses.agpl3Only
> +    ]
> +    ++ lib.optional isCef lib.licenses.bsd3;

I don't think BSD3 should be added here, neither does [`obs-studio`](https://github.com/NixOS/nixpkgs/blob/5fb08bdc778428c1e7d2726aa18ad3531b246694/pkgs/applications/video/obs-studio/default.nix#L262) which also uses CEF. The license is already correctly set on the `cef-binary` derivation, which this one depends on.
