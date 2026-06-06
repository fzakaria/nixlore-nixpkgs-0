From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pnpmBuildHook: init and migrate some packages
Date: Sat, 06 Jun 2026 18:52:08 +0000
Message-ID: <487046.rc3368045583@nixpkgs.nixlore.dev>
In-Reply-To: <487046.rc3367971063@nixpkgs.nixlore.dev>
References: <487046@nixpkgs.nixlore.dev> <487046.rc3367971063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487046#discussion_r3368045583
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/hooks/pnpm.section.md b/doc/hooks/pnpm.section.md
> @@ -0,0 +1,142 @@
> [...]
> +  pnpmConfigHook,
> +  fetchPnpmDeps,
> +  emptyDirectory,
> +  pnpm_10,
> +}:
> +let
> +  pnpm = pnpm_10;
> +in

The issue is that pnpm's lockfile format changes very regularly, and each major version can only read a certain subset of lockfile formats, so packages that work with more than one version are the exception rather than the norm. It sucks, but that's the way it is with this package manager, so pinning explicitly is much better maintainance-wise, since otherwise on many releases we'd have to pin packages anyways.
