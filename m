From: "2hexed" <2hexed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Fri, 30 Jan 2026 11:08:08 +0000
Message-ID: <469315.rc2745748369@nixpkgs.nixlore.dev>
In-Reply-To: <469315.rc2743425614@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev> <469315.rc2743425614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#discussion_r2745748369
X-GitHub-Login: 2hexed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/brave.nix b/nixos/modules/programs/brave.nix
> @@ -0,0 +1,125 @@
> [...]
> +    "brave/policies/managed/extra.json" = lib.mkIf (mergedExtraOpts != { }) {
> +      text = builtins.toJSON mergedExtraOpts;
> +    };
> +
> +    # First-run initial preferences (optional)
> +    "brave/initial_preferences" = lib.mkIf (cfg.initialPrefs != { }) {
> +      text = builtins.toJSON cfg.initialPrefs;
> +    };

Yes, that won't actually work but since chromium supports it, Brave *might* just end up supporting it which is why I planned to have it
