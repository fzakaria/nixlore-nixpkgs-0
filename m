From: "copilot-pull-request-reviewer" <copilot-pull-request-reviewer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zotero: Use release channel
Date: Wed, 10 Jun 2026 12:31:22 +0000
Message-ID: <519431.rc3388279027@nixpkgs.nixlore.dev>
In-Reply-To: <519431.patch.96a484e28e9b@nixpkgs.nixlore.dev>
References: <519431@nixpkgs.nixlore.dev> <519431.patch.96a484e28e9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519431#discussion_r3388279027
X-GitHub-Login: copilot-pull-request-reviewer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
> @@ -223,30 +224,48 @@ buildNpmPackage (finalAttrs: {
> [...]
> +      }"
> +    ''
> +    + ''
> +      chmod -R u+w app/xulrunner/
> +
> +      build_dir=$(mktemp -d)
> +      ./app/scripts/prepare_build -s ./build -o "$build_dir" -c release
> +      ./app/build.sh -d "$build_dir" -c release -s \

A temporary build directory is created but never cleaned up. Even though Nix builds are sandboxed, leaving large temp directories around for the duration of the build can increase disk pressure and make failures harder to diagnose. Consider adding a `trap`-based cleanup (and removing the directory on normal exit) after `mktemp -d`.
