From: "OulipianSummer" <OulipianSummer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rhine: init at 0.4.1, river-channel: init at 0.4.1
Date: Wed, 23 Sep 2026 05:08:23 +0000
Message-ID: <563730.rc4079238098@nixpkgs.nixlore.dev>
In-Reply-To: <563730.rc4076297932@nixpkgs.nixlore.dev>
References: <563730@nixpkgs.nixlore.dev> <563730.rc4076297932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563730#discussion_r4079238098
X-GitHub-Login: OulipianSummer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rh/rhine/package.nix b/pkgs/by-name/rh/rhine/package.nix
> @@ -0,0 +1,88 @@
> [...]
> +  zigBuildFlags = [
> +    "-Dnotify=${boolToString withNotify}"
> +    "-Dstrip=${boolToString withDebug}"
> +  ];
> +
> +  postConfigure = ''
> +    ln -s ${finalAttrs.zigDeps} $ZIG_GLOBAL_CACHE_DIR/p
> +  '';

The derivation doesn't build properly without implementing the `zigDeps` as a postConfigure hook. I don't remember where I got this pattern from but I borrowed it from another zig package in nixpkgs,
