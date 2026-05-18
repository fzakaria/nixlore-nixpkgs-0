From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: Use release channel
Date: Mon, 18 May 2026 16:31:25 +0000
Message-ID: <519431.rc3260493427@nixpkgs.nixlore.dev>
In-Reply-To: <519431.patch.96a484e28e9b@nixpkgs.nixlore.dev>
References: <519431@nixpkgs.nixlore.dev> <519431.patch.96a484e28e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519431#discussion_r3260493427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -223,30 +223,48 @@ buildNpmPackage (finalAttrs: {
> [...]
> +      }"
> +    ''
> +    + ''
> +      chmod -R u+w app/xulrunner/
> +
> +      build_dir=$(mktemp -d)
> +      ./app/scripts/prepare_build -s ./build -o "$build_dir" -c release
> +      ./app/build.sh -d "$build_dir" -c release -s \

Does keep-failed than still show the build? I think so, right?
