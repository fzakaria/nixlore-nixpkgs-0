From: "dyfrgi" <dyfrgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix and update En Croissant package
Date: Sun, 07 Dec 2025 19:17:26 +0000
Message-ID: <466013.rc2596533961@nixpkgs.nixlore.dev>
In-Reply-To: <466013.patch.e82dc318a6fe@nixpkgs.nixlore.dev>
References: <466013@nixpkgs.nixlore.dev> <466013.patch.e82dc318a6fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466013#discussion_r2596533961
X-GitHub-Login: dyfrgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/en/en-croissant/package.nix b/pkgs/by-name/en/en-croissant/package.nix
> @@ -6,53 +6,59 @@
> [...]
> +  cargoHash = "sha256-tJ2Fsb/0wtSlvx/Z2khf/gQk4Ib24j4EzNjPL5shqAU=";
>  
>    buildAndTestSubdir = cargoRoot;
>  
> +  postPatch = ''
> +    # Disable updater artifact creation in the Tauri configuration
> +    substituteInPlace src-tauri/tauri.conf.json \
> +      --replace-fail '"createUpdaterArtifacts": "v1Compatible"' '"createUpdaterArtifacts": false'

Should we also clear .plugins.updater.endpoints like other similar changes have done?
