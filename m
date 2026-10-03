From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pydicom: Add stripExclude for data files in pydicom
Date: Sat, 03 Oct 2026 14:58:22 +0000
Message-ID: <569797.rc4173632411@nixpkgs.nixlore.dev>
In-Reply-To: <569797.patch.3d8c093c74b9@nixpkgs.nixlore.dev>
References: <569797@nixpkgs.nixlore.dev> <569797.patch.3d8c093c74b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569797#discussion_r4173632411
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
> @@ -27,88 +27,97 @@ let
> [...]
> +      mainProgram = "pydicom";
> +      homepage = "https://pydicom.github.io";
> +      changelog = "https://github.com/pydicom/pydicom/releases/tag/${finalAttrs.src.tag}";
> +      license = lib.licenses.mit;
> +      maintainers = with lib.maintainers; [ bcdarwin ];
> +    };
> +  }
> +  // lib.optionalAttrs stdenv.hostPlatform.isDarwin {

Wouldn't we want to exclude stripping data files unconditionally? I.e., just because GNU strip doesn't truncate these files for whatever reason doesn't mean we shouldn't stop it from running?
