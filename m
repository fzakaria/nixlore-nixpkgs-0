From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mystmd: 1.3.18 -> 1.8.3
Date: Sun, 03 May 2026 13:52:02 +0000
Message-ID: <511992.rc3178206459@nixpkgs.nixlore.dev>
In-Reply-To: <511992.patch.29bd4475ae60@nixpkgs.nixlore.dev>
References: <511992@nixpkgs.nixlore.dev> <511992.patch.29bd4475ae60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511992#discussion_r3178206459
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/my/mystmd/package.nix b/pkgs/by-name/my/mystmd/package.nix
> @@ -41,9 +109,9 @@ buildNpmPackage rec {
>    meta = {
>      description = "Command line tools for working with MyST Markdown";
>      homepage = "https://github.com/jupyter-book/mystmd";
> -    changelog = "https://github.com/jupyter-book/mystmd/blob/${src.rev}/packages/myst-cli/CHANGELOG.md";
> +    changelog = "https://github.com/jupyter-book/mystmd/blob/mystmd@${version}/packages/myst-cli/CHANGELOG.md";

You are (well, will be) the maintainer, so I defer to you on this. But I think this is a downgrade: it will break whenever `version` is, e.g., `1.8.3-unstable-2026-05-03` (because then `mystmd@${version}` is not a rev in the repository). `finalAttrs.src.rev`, however, is correct regardless of version, and regardless of whether you set `src.tag` above.
