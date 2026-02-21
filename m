From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opnborg: 0.1.74 -> 0.1.78
Date: Sat, 21 Feb 2026 21:23:19 +0000
Message-ID: <487529.rc2836662054@nixpkgs.nixlore.dev>
In-Reply-To: <487529.rc2836493034@nixpkgs.nixlore.dev>
References: <487529@nixpkgs.nixlore.dev> <487529.rc2836493034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487529#discussion_r2836662054
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/opnborg/package.nix b/pkgs/by-name/op/opnborg/package.nix
> @@ -26,15 +25,10 @@ buildGoModule (finalAttrs: {
>  
>    passthru.updateScript = nix-update-script { };
>  
> -  nativeInstallCheckInputs = [ versionCheckHook ];

Looking at the https://nixpkgs-update-logs.nix-community.org/opnborg/2026-01-25.log the auto update to 1.76 was blocked because the [version was not updated](https://github.com/paepckehh/opnborg/blob/fee85e0847855facc7798262ecd1201a56b94ea9/api.go#L9). You need to update the `SemVer` each time you tag a release.
