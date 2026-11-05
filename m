From: "TomaSajt" <TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] joystickwake: 0.5.2 -> 1.0, modernize
Date: Thu, 05 Nov 2026 21:01:38 +0000
Message-ID: <583637.rc4486018851@nixpkgs.nixlore.dev>
In-Reply-To: <583637.patch.47e2bdcdfdaf@nixpkgs.nixlore.dev>
References: <583637@nixpkgs.nixlore.dev> <583637.patch.47e2bdcdfdaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583637#discussion_r4486018851
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/jo/joystickwake/package.nix b/pkgs/by-name/jo/joystickwake/package.nix
> @@ -1,45 +1,68 @@
> [...]
> -    hash = "sha256-qIXXlwZec4CQk93gmY5O3mdGdlNCeXWTr/DDw4vwRUM=";
> +    hash = "sha256-p2zhoOLO3WLyn5U6X1c4diywNBmOZNb7Y9l9RoZDlQo=";
>    };
>  
> -  build-system = with python3.pkgs; [
> +  postPatch = ''
> +    substituteInPlace setup.py \
> +      --replace-fail "/etc/xdg/autostart" "etc/xdg/autostart"

Could you leave a comment explaining the patch? Something about installing relative to $out.
