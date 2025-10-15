From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaak: 2025.1.2 -> 2025.6.1
Date: Wed, 15 Oct 2025 14:42:04 +0000
Message-ID: <452278.rc2432846207@nixpkgs.nixlore.dev>
In-Reply-To: <452278.patch.2cbdeaade8dc@nixpkgs.nixlore.dev>
References: <452278@nixpkgs.nixlore.dev> <452278.patch.2cbdeaade8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452278#discussion_r2432846207
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yaak/package.nix b/pkgs/by-name/ya/yaak/package.nix
> @@ -66,11 +74,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
>  
>    postPatch = ''
>      substituteInPlace src-tauri/tauri.conf.json \
> -      --replace-fail '"createUpdaterArtifacts": "v1Compatible"' '"createUpdaterArtifacts": false' \
>        --replace-fail '"0.0.0"' '"${finalAttrs.version}"'
> +    substituteInPlace src-tauri/tauri.commercial.conf.json \
> +      --replace-fail '"createUpdaterArtifacts": "v1Compatible"' '"createUpdaterArtifacts": false' \
> +      --replace-fail '"https://update.yaak.app/check/{{target}}/{{arch}}/{{current_version}}"' '"https://non.existent.domain"'

Borrowed from #424876
