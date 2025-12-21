From: "GeoffreyFrogeye" <GeoffreyFrogeye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zelbar: init at 1.2.0
Date: Sun, 21 Dec 2025 14:36:01 +0000
Message-ID: <472969.rc2637864098@nixpkgs.nixlore.dev>
In-Reply-To: <472969.patch.fb9716b40f3f@nixpkgs.nixlore.dev>
References: <472969@nixpkgs.nixlore.dev> <472969.patch.fb9716b40f3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472969#discussion_r2637864098
X-GitHub-Login: GeoffreyFrogeye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ze/zelbar/package.nix b/pkgs/by-name/ze/zelbar/package.nix
> @@ -0,0 +1,62 @@
> [...]
> +    pixman
> +    wayland
> +    wayland-protocols
> +  ];
> +
> +  postPatch = ''
> +    ln -s ${finalAttrs.deps} $ZIG_GLOBAL_CACHE_DIR/p
> +  '';

Those are the instructions provided by the zon2nix repo, however I see more packages in nixpkgs using `zigBuildFlags = [ "--system" "${finalAttrs.deps}" ];`. I am not sure which is best. From what I can see they provide similar results.
