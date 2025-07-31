From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchFromGitHub: add archiveReproducibilityWorkaround option
Date: Thu, 31 Jul 2025 14:26:58 +0000
Message-ID: <428377.rc2245563646@nixpkgs.nixlore.dev>
In-Reply-To: <428377.rc2231702950@nixpkgs.nixlore.dev>
References: <428377@nixpkgs.nixlore.dev> <428377.rc2231702950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428377#discussion_r2245563646
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgithub/default.nix b/pkgs/build-support/fetchgithub/default.nix
> @@ -30,6 +34,18 @@ lib.makeOverridable (
> [...]
> +    archiveReproducibilityWorkaround
> +    -> (
> +      (tag != null)
> +      && (rev == null)
> +      && !fetchSubmodules
> +      && (leaveDotGit == null)
> +      && !deepClone
> +      && !forceFetchGit

Technically we could implement all of these if we clone instead of fetching tree. I'll add a comment about that.
