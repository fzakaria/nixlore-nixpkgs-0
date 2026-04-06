From: "Yus314" <Yus314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kasane: init at 0.6.0
Date: Mon, 06 Apr 2026 23:08:54 +0000
Message-ID: <504588.rc3042119562@nixpkgs.nixlore.dev>
In-Reply-To: <504588.rc3005797388@nixpkgs.nixlore.dev>
References: <504588@nixpkgs.nixlore.dev> <504588.rc3005797388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504588#discussion_r3042119562
X-GitHub-Login: Yus314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kasane/package.nix b/pkgs/by-name/ka/kasane/package.nix
> @@ -0,0 +1,111 @@
> [...]
> +    description = "Alternative frontend for the Kakoune text editor";
> +    homepage = "https://github.com/Yus314/kasane";
> +    license = with lib.licenses; [
> +      mit
> +      asl20
> +    ];
> +    changelog = "https://github.com/Yus314/kasane/releases/tag/v${finalAttrs.version}";
> +    platforms = lib.platforms.linux ++ lib.platforms.darwin;

Removed in a6bf2d5. `buildRustPackage` intersects `meta.platforms` with `rustc.targetPlatforms` by default, so the explicit list was redundant.
