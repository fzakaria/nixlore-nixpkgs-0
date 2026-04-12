From: "djmaxus" <djmaxus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mpm: init at 2026.3
Date: Sun, 12 Apr 2026 13:13:17 +0000
Message-ID: <506150.rc3069503492@nixpkgs.nixlore.dev>
In-Reply-To: <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
References: <506150@nixpkgs.nixlore.dev> <506150.patch.076d153c6d17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506150#discussion_r3069503492
X-GitHub-Login: djmaxus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mpm/package.nix b/pkgs/by-name/mp/mpm/package.nix
> @@ -0,0 +1,85 @@
> [...]
> +    };
> +
> +    passthru.lib = {
> +      inherit wrapInFHSEnv;
> +    };
> +  });
> +in
> +(if (stdenvNoCC.hostPlatform.isLinux && fhsEnvFlag) then (wrapInFHSEnv deriv) else deriv)

FHSEnv wrapper definition reused here. Braces are for better structure
