From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shadps4: 0.12.5 -> 0.13.0
Date: Fri, 09 Jan 2026 19:18:51 +0000
Message-ID: <474524.rc2677355568@nixpkgs.nixlore.dev>
In-Reply-To: <474524.patch.f3a7eb9e4c9b@nixpkgs.nixlore.dev>
References: <474524@nixpkgs.nixlore.dev> <474524.patch.f3a7eb9e4c9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474524#discussion_r2677355568
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sh/shadps4/package.nix b/pkgs/by-name/sh/shadps4/package.nix
> @@ -42,39 +56,68 @@
> [...]
>  
> +  postPatch = ''
> +    substituteInPlace src/common/scm_rev.cpp.in \
> +      --replace-fail @APP_VERSION@ ${finalAttrs.version} \
> +      --replace-fail @GIT_REV@ $(cat COMMIT) \
> +      --replace-fail @GIT_BRANCH@ ${finalAttrs.version} \
> +      --replace-fail @GIT_DESC@ nixpkgs \
> +      --replace-fail @BUILD_DATE@ $(cat SOURCE_DATE_EPOCH)

where is this information used? this program has no --version flag
