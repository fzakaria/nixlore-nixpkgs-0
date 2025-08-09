From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tomb: 2.12 -> 2.13
Date: Sat, 09 Aug 2025 11:42:18 +0000
Message-ID: <431098.rc2264678532@nixpkgs.nixlore.dev>
In-Reply-To: <431098.patch.3be7b9f72a59@nixpkgs.nixlore.dev>
References: <431098@nixpkgs.nixlore.dev> <431098.patch.3be7b9f72a59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431098#discussion_r2264678532
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/to/tomb/package.nix b/pkgs/by-name/to/tomb/package.nix
> @@ -63,6 +63,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
>      # if not, it shows .tomb-wrapped when running
>      substituteInPlace tomb \
>        --replace-fail 'TOMBEXEC=$0' 'TOMBEXEC=tomb'
> +
> +    # Fix version variable
> +    sed -i 's/VERSION=".*"/VERSION="${finalAttrs.version}"/' tomb


**Note for reviewers:**
Updated the `VERSION` environment variable to prevent `passthru.tests.version` from failing.

For this 2.13.0 hotfix release, `VERSION` remains set to `2.12.0`: [https://github.com/dyne/tomb/blob/v2.13/tomb#L33](https://github.com/dyne/tomb/blob/v2.13/tomb#L33)
