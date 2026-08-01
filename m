From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_dovi-tool:_2.3.2_=E2=86=92_2.3.3?=
Date: Sat, 01 Aug 2026 20:48:00 +0000
Message-ID: <542114.rc3696601664@nixpkgs.nixlore.dev>
In-Reply-To: <542114.patch.f1a92323bb55@nixpkgs.nixlore.dev>
References: <542114@nixpkgs.nixlore.dev> <542114.patch.f1a92323bb55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542114#discussion_r3696601664
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/do/dovi-tool/package.nix b/pkgs/by-name/do/dovi-tool/package.nix
> @@ -54,7 +54,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
>    versionCheckProgram = "${placeholder "out"}/bin/dovi_tool";
>    doInstallCheck = true;
>  
> -  passthru.updateScript = nix-update-script { };
> +  passthru.updateScript = gitUpdater {
> +    ignoredVersions = "libdovi-";
> +  };

did this update the cargo hash or was that done manually?
