From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-dawn: init at v20260624.223603
Date: Wed, 04 Feb 2026 08:26:57 +0000
Message-ID: <483788.rc2762786666@nixpkgs.nixlore.dev>
In-Reply-To: <483788.rc2730478363@nixpkgs.nixlore.dev>
References: <483788@nixpkgs.nixlore.dev> <483788.rc2730478363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483788#discussion_r2762786666
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/go/google-dawn/package.nix b/pkgs/by-name/go/google-dawn/package.nix
> @@ -0,0 +1,104 @@
> [...]
> +  name = "google-dawn";
> +  version = "v20260124.162112";
> +  src = fetchFromGitHub {
> +    owner = "google";
> +    repo = "dawn";
> +    rev = finalAttrs.version;
> +    hash = "sha256-dOYx58EsoPQm77FzHwSfMB4gORNQ1mv84coyAc4n1dM";
> +    fetchSubmodules = false;

I'm speculating here, but maybe we could use https://ryantm.github.io/nixpkgs/builders/fetchers/#fetchgit's sparsecheckout, and then kind of adhoc pull in the pinned chrome internal submodule separately with a separate fetchgit call and kind of merge the two srcs together in the patchPhase.

It may also make sense to open an issue about this upstream.
