From: "CameronCandau" <CameronCandau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-drive-cli: init at 0.8.0
Date: Tue, 07 Jul 2026 07:38:04 +0000
Message-ID: <530138.rc3534517214@nixpkgs.nixlore.dev>
In-Reply-To: <530138.rc3508941247@nixpkgs.nixlore.dev>
References: <530138@nixpkgs.nixlore.dev> <530138.rc3508941247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530138#discussion_r3534517214
X-GitHub-Login: CameronCandau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/proton-drive-cli/package.nix b/pkgs/by-name/pr/proton-drive-cli/package.nix
> @@ -0,0 +1,166 @@
> [...]
> +      runHook preInstall
> +
> +      mkdir -p $out
> +      cp -R node_modules $out/
> +
> +      drive_sdk="$out/node_modules/@protontech/drive-sdk"
> +      rm -rf "$drive_sdk"
> +      cp -R --dereference node_modules/@protontech/drive-sdk "$out/node_modules/@protontech/"

Just realized this was no longer needed after upstream's layout changes and deleted these lines.
