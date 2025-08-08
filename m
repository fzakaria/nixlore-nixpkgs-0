From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] igs-client: init at 0-unstable-2025-07-14
Date: Fri, 08 Aug 2025 04:02:56 +0000
Message-ID: <431563.rc2261883786@nixpkgs.nixlore.dev>
In-Reply-To: <431563.rc2258981349@nixpkgs.nixlore.dev>
References: <431563@nixpkgs.nixlore.dev> <431563.rc2258981349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431563#discussion_r2261883786
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ig/igs-client/package.nix b/pkgs/by-name/ig/igs-client/package.nix
> @@ -0,0 +1,80 @@
> [...]
> +  buildNpmPackage,
> +  fetchFromGitHub,
> +  electron,
> +  copyDesktopItems,
> +  makeDesktopItem,
> +  versionCheckHook,
> +  nix-update-script,
> +  makeWrapper,

It's used, but the import is unused.  `makeWrapper` is not in `nativeBuildInputs` and it still builds.  I assume it's because it's somehow already in the environment.  If you want to make it clear, please add `makeWrapper` to `nativeBuildInputs`.
