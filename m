From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/brave: system-wide brave module/options
Date: Tue, 17 Feb 2026 02:45:32 +0000
Message-ID: <469315.rc2814730252@nixpkgs.nixlore.dev>
In-Reply-To: <469315.rc2743425614@nixpkgs.nixlore.dev>
References: <469315@nixpkgs.nixlore.dev> <469315.rc2743425614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469315#discussion_r2814730252
X-GitHub-Login: buckley310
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

I think we should remove `initial_preferences` file and the `initialPrefs` option until Brave supports it.
If you want, you can just comment them out and add a link to the upstream Brave github issue.
