From: "arunoruto" <arunoruto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] beszel: fix Darwin build
Date: Wed, 20 May 2026 15:24:08 +0000
Message-ID: <522076.rc3275131199@nixpkgs.nixlore.dev>
In-Reply-To: <522076.patch.2d4b9adc8939@nixpkgs.nixlore.dev>
References: <522076@nixpkgs.nixlore.dev> <522076.patch.2d4b9adc8939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522076#discussion_r3275131199
X-GitHub-Login: arunoruto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/beszel/package.nix b/pkgs/by-name/be/beszel/package.nix
> @@ -53,7 +55,13 @@ buildGo126Module (finalAttrs: {
> [...]
>  
> -  tags = [ "testing" ];
> +  patches = [
> +    (fetchpatch {
> +      name = "fix-updater-after-system-manager-shutdown.patch";
> +      url = "https://github.com/henrygd/beszel/commit/c538d1de1cf3f4664a2d98086341884a217846e7.patch";
> +      hash = "sha256-voIT9b14pgfhnbJrqgoIbQtwZPU1JF0fblybjG9mzvM=";
> +    })

Maybe add a comment with the link to a PR/issue, so we know when to remove the patch
