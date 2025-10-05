From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scaleway-cli: 2.42.0 -> 2.43.0
Date: Sun, 05 Oct 2025 14:49:17 +0000
Message-ID: <445594.rc2404519296@nixpkgs.nixlore.dev>
In-Reply-To: <445594.patch.c2013e62fbdc@nixpkgs.nixlore.dev>
References: <445594@nixpkgs.nixlore.dev> <445594.patch.c2013e62fbdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445594#discussion_r2404519296
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scaleway-cli/package.nix b/pkgs/by-name/sc/scaleway-cli/package.nix
> @@ -46,6 +46,8 @@ buildGoModule rec {
>        --replace-warn "TestSdkStandardErrors" "SkipSdkStandardErrors"
>    '';
>  
> +  nativeBuildInputs = [ writableTmpDirAsHomeHook ];

nativeInstallCheckInputs would be a better place, also while we are at it, maybe replace the ad-hoc test with versionCheckHook?
